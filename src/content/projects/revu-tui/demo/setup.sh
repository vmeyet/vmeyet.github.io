# Sourced by demo.tape: builds a made-up repository with one branch to review, under an empty home.

demo="$(mktemp -d)"
export HOME="$demo/home" XDG_CONFIG_HOME="$demo/home/.config" REVU_CACHE_DIR="$demo/home/.cache/revu"
export GIT_CONFIG_GLOBAL=/dev/null GIT_AUTHOR_NAME=Nina GIT_AUTHOR_EMAIL=nina@example.com
export GIT_COMMITTER_NAME=Nina GIT_COMMITTER_EMAIL=nina@example.com
mkdir -p "$HOME" "$demo/widgets/src"
cd "$demo/widgets" || return

cat > README.md <<'EOF'
# widgets

Billing for the widget shop.
EOF

cat > src/money.rs <<'EOF'
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub struct Money {
    cents: i64,
}

impl Money {
    pub fn from_cents(cents: i64) -> Self {
        Self { cents }
    }

    pub fn is_zero(self) -> bool {
        self.cents == 0
    }
}
EOF

cat > src/charge.rs <<'EOF'
use crate::ledger::{Entry, Ledger};
use crate::money::Money;

pub struct Charge {
    pub customer: String,
    pub amount: Money,
}

pub fn apply(ledger: &mut Ledger, charge: &Charge) -> Result<Entry, ChargeError> {
    if charge.amount.is_zero() {
        return Err(ChargeError::Empty);
    }
    let entry = Entry::debit(&charge.customer, charge.amount);
    ledger.push(entry.clone());
    Ok(entry)
}

#[derive(Debug, PartialEq)]
pub enum ChargeError {
    Empty,
}
EOF

git init --quiet --initial-branch main
git add --all
git commit --quiet --message "Charge a customer"
git switch --quiet --create refund-limit

cat >> README.md <<'EOF'

## Refunds

A refund above 500.00 is refused. Ask a manager to split it.
EOF

sed -i.bak 's/pub fn from_cents/pub const fn from_cents/' src/money.rs
rm src/money.rs.bak

cat > src/charge.rs <<'EOF'
use crate::ledger::{Entry, Ledger};
use crate::money::Money;

const REFUND_LIMIT: Money = Money::from_cents(50_000);

pub struct Charge {
    pub customer: String,
    pub amount: Money,
}

pub fn apply(ledger: &mut Ledger, charge: &Charge) -> Result<Entry, ChargeError> {
    if charge.amount.is_zero() {
        return Err(ChargeError::Empty);
    }
    let entry = Entry::debit(&charge.customer, charge.amount);
    ledger.push(entry.clone());
    Ok(entry)
}

pub fn refund(ledger: &mut Ledger, charge: &Charge) -> Result<Entry, ChargeError> {
    if charge.amount > REFUND_LIMIT {
        return Err(ChargeError::OverLimit { limit: REFUND_LIMIT });
    }
    let entry = Entry::credit(&charge.customer, charge.amount);
    ledger.push(entry.clone());
    Ok(entry)
}

#[derive(Debug, PartialEq)]
pub enum ChargeError {
    Empty,
    OverLimit { limit: Money },
}
EOF

git commit --quiet --all --message "Refuse refunds over the limit"
