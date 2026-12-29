"""The refund routes the back office calls."""

from billing.refund import RefundRefused, refund_all
from billing.web import Request, Response, clock
from billing.web import conflict, not_found, ok


def post_refund(request: Request) -> Response:
    order = request.shop.orders.find(request.params["order_id"])
    if order is None:
        return not_found("order")
    ledger, now = request.shop.ledger, clock.now()
    try:
        refund = refund_all(order, ledger, now)
    except RefundRefused as refused:
        return conflict(str(refused))
    return ok(refund)
