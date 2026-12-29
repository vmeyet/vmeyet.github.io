"""A made-up GitLab for the demo: `mrs.json` and the git checkout it is started in, as the API answers them to revu."""

import gzip
import hashlib
import json
import re
import ssl
import subprocess
import sys
from datetime import datetime, timedelta, timezone
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from itertools import count
from pathlib import Path
from urllib.parse import unquote, urlsplit

HOST = "gitlab.acme.test"
PROJECT = "acme/widgets"
WEB = f"https://{HOST}/{PROJECT}/-/merge_requests"
ME = "nina"
PEOPLE = ["nina", "omar", "lea", "sam"]
NOW = datetime.now(timezone.utc)

ids = count(500)
drafts, published = [], []


def git(*args):
    return subprocess.run(["git", *args], check=True, capture_output=True, text=True).stdout


def ago(hours):
    return (NOW - timedelta(hours=hours)).isoformat()


def user(name):
    return {"id": PEOPLE.index(name) + 1, "username": name, "name": name.title()}


def nodes(items):
    return {"nodes": list(items), "pageInfo": {"hasNextPage": False, "endCursor": None}}


def load(path):
    """The MRs of `path`; the one with a branch in the checkout takes its commits and its size from there."""
    mrs = {mr["iid"]: mr for mr in json.loads(Path(path).read_text())}
    branches = git("branch", "--format=%(refname:short)").split()
    for mr in mrs.values():
        mr["is_real"] = mr["branch"] in branches
        mr["base"] = git("rev-parse", "main").strip()
        mr["head"] = git("rev-parse", mr["branch"]).strip() if mr["is_real"] else hashlib.sha1(mr["title"].encode()).hexdigest()
        if mr["is_real"]:
            counts = [line.split() for line in git("diff", "--numstat", "main", mr["branch"]).splitlines()]
            mr["size"] = [sum(int(c[0]) for c in counts), sum(int(c[1]) for c in counts), len(counts)]
    return mrs


def reviewers(mr):
    sent = {ME: "REVIEWED"} if published and mr["is_real"] else {}
    return mr["reviewers"] | sent


def approvers(mr):
    return [name for name, state in mr["reviewers"].items() if state == "APPROVED"]


def row(mr):
    """An MR as GraphQL lists it."""
    additions, deletions, files = mr["size"]
    threads = len(mr.get("threads", []))
    return {
        "iid": str(mr["iid"]),
        "state": "opened",
        "diffHeadSha": mr["head"],
        "title": mr["title"],
        "description": mr.get("description", ""),
        "draft": False,
        "webUrl": f"{WEB}/{mr['iid']}",
        "updatedAt": ago(mr["hours"]),
        "createdAt": ago(mr["hours"] + 20),
        "sourceBranch": mr["branch"],
        "targetBranch": mr.get("target", "main"),
        "conflicts": False,
        "project": {"id": "gid://gitlab/Project/7", "fullPath": PROJECT},
        "author": user(mr["author"]),
        "approved": bool(approvers(mr)),
        "approvedBy": nodes({"username": name} for name in approvers(mr)),
        "approvalsLeft": 0 if approvers(mr) else 1,
        "reviewers": nodes({"username": n, "mergeRequestInteraction": {"reviewState": s}} for n, s in reviewers(mr).items()),
        "headPipeline": {"status": mr.get("pipeline", "SUCCESS")},
        "resolvableDiscussionsCount": threads,
        "resolvedDiscussionsCount": 0,
        "labels": nodes([]),
        "userNotesCount": threads,
        "commenters": nodes({"username": thread["author"]} for thread in mr.get("threads", [])),
        "detailedMergeStatus": mr.get("merge", "NOT_APPROVED"),
        "userPermissions": {"canMerge": True},
        "diffStatsSummary": {"additions": additions, "deletions": deletions, "fileCount": files},
    }


def graphql(mrs, ask):
    if "Awards" in ask["query"]:
        return {"project": {"mergeRequest": {"notes": nodes([])}}}
    if "Sizes" in ask["query"]:
        asked = ask["variables"]
        return {"p0": {"mergeRequests": nodes(row(mrs[int(iid)]) for iid in asked["i0"] if int(iid) in mrs)}}
    rows = [row(mr) for mr in mrs.values()]
    return {
        "project": {"mergeRequests": nodes(rows)},
        "currentUser": {
            "username": ME,
            "reviewRequested": nodes(r for r in rows if ME in mrs[int(r["iid"])]["reviewers"]),
            "assigned": nodes([]),
            "authored": nodes(r for r in rows if r["author"]["username"] == ME),
        },
    }


def merge_request(mr):
    pipeline = {"id": 900 + mr["iid"], "status": mr.get("pipeline", "SUCCESS").lower()}
    return {
        "iid": mr["iid"],
        "title": mr["title"],
        "description": mr.get("description", ""),
        "state": "opened",
        "draft": False,
        "author": user(mr["author"]),
        "source_branch": mr["branch"],
        "target_branch": mr.get("target", "main"),
        "web_url": f"{WEB}/{mr['iid']}",
        "updated_at": ago(mr["hours"]),
        "diff_refs": {"base_sha": mr["base"], "head_sha": mr["head"], "start_sha": mr["base"]},
        "head_pipeline": pipeline,
        "changes_count": str(mr["size"][2]),
        "reviewers": [user(name) for name in mr["reviewers"]],
        "detailed_merge_status": mr.get("merge", "NOT_APPROVED").lower(),
    }


def approvals(mr):
    given = approvers(mr)
    return {
        "approved": bool(given),
        "approvals_left": 0 if given else 1,
        "user_can_approve": mr["author"] != ME,
        "approved_by": [{"user": user(name)} for name in given],
    }


def diffs(mr):
    if not mr["is_real"]:
        return []
    files = []
    for line in git("diff", "--name-status", "main", mr["branch"]).splitlines():
        status, path = line.split("\t")
        patch = git("diff", "main", mr["branch"], "--", path)
        files.append({"old_path": path, "new_path": path, "new_file": status == "A", "diff": patch[patch.index("@@") :]})
    return files


def note(author, body, position, created_at):
    return {
        "id": next(ids),
        "type": "DiffNote",
        "body": body,
        "author": user(author),
        "created_at": created_at,
        "updated_at": created_at,
        "resolvable": True,
        "resolved": False,
        "position": position,
    }


def discussions(mr):
    refs = {"base_sha": mr["base"], "head_sha": mr["head"], "start_sha": mr["base"], "position_type": "text"}
    threads = [
        note(t["author"], t["body"], {**refs, "old_path": t["path"], "new_path": t["path"], "new_line": t["line"]}, ago(t["hours"]))
        for t in mr.get("threads", [])
    ]
    mine = [note(ME, draft["note"], draft["position"], NOW.isoformat()) for draft in published if mr["is_real"]]
    return [{"id": f"thread{index}", "notes": [thread]} for index, thread in enumerate(threads + mine)]


def cobertura(mr):
    """The tests ran every line that holds code, but those `missed` names."""
    classes = []
    for path, missed in mr["missed"].items():
        code = git("show", f"{mr['branch']}:{path}").splitlines()
        ran = [n for n, text in enumerate(code, 1) if re.match(r"\s*(\w.*[^,(]|@.*)$", text) and n not in missed]
        lines = "".join(f'<line number="{n}" hits="{int(n in ran)}"/>' for n in sorted(ran + missed))
        classes.append(f'<class filename="{path}"><lines>{lines}</lines></class>')
    sources = f"<sources><source>/builds/{PROJECT}</source></sources>"
    return f'<coverage>{sources}<packages><package name="billing"><classes>{"".join(classes)}</classes></package></packages></coverage>'


def answer_mr(mr, rest, method, body):
    """What `/merge_requests/:iid<rest>` answers."""
    if rest == "/draft_notes" and method == "POST":
        drafts.append({"id": next(ids), "note": body["note"], "position": body.get("position")})
        return drafts[-1]
    if rest == "/draft_notes/bulk_publish":
        published.extend(drafts)
        drafts.clear()
        return {}
    if rest == "/pipelines":
        return [{"id": 900 + mr["iid"], "project_id": 7, "sha": mr["head"], "status": mr.get("pipeline", "SUCCESS").lower()}]
    reads = {"": merge_request, "/approvals": approvals, "/diffs": diffs, "/discussions": discussions}
    if rest in reads:
        return reads[rest](mr)
    return drafts if rest == "/draft_notes" and mr["is_real"] else []


def answer(mrs, path, query, method, body):
    """What one request gets: JSON, the text of a file, or a packed report."""
    if path == "/api/graphql":
        return {"data": graphql(mrs, body)}
    if path == "/api/v4/user":
        return user(ME)
    if path == "/api/v4/projects/7":
        return {"path_with_namespace": PROJECT}
    if found := re.fullmatch(r"/api/v4/projects/[^/]+/merge_requests/(\d+)(/.*)?", path):
        return answer_mr(mrs[int(found[1])], found[2] or "", method, body)
    if found := re.fullmatch(r"/api/v4/projects/[^/]+/repository/files/([^/]+)/raw", path):
        return git("show", f"{query.removeprefix('ref=')}:{unquote(found[1])}")
    if found := re.fullmatch(r"/api/v4/projects/[^/]+/pipelines/(\d+)/jobs", path):
        iid = int(found[1]) - 900
        report = [{"file_type": "cobertura"}] if "missed" in mrs[iid] else []
        return [{"id": iid, "name": "test", "stage": "test", "status": "success", "web_url": WEB, "artifacts": report}]
    if found := re.fullmatch(r"/api/v4/projects/7/jobs/(\d+)/artifacts", path):
        return gzip.compress(cobertura(mrs[int(found[1])]).encode())
    return []


def encoded(found):
    if isinstance(found, bytes):
        return found
    text = found if isinstance(found, str) else json.dumps(found)
    return text.encode()


class GitLab(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    mrs = {}

    def reply(self):
        length = int(self.headers.get("content-length", 0))
        body = json.loads(self.rfile.read(length)) if length else {}
        url = urlsplit(self.path)
        data = encoded(answer(self.mrs, url.path, url.query, self.command, body))
        self.send_response(200)
        self.send_header("content-length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    do_GET = do_POST = do_PUT = do_DELETE = reply


def main():
    mrs_file, certificate, key = sys.argv[1:]
    GitLab.mrs = load(mrs_file)
    server = ThreadingHTTPServer(("127.0.0.1", 443), GitLab)
    tls = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    tls.load_cert_chain(certificate, key)
    server.socket = tls.wrap_socket(server.socket, server_side=True)
    server.serve_forever()


if __name__ == "__main__":
    main()
