# Partial refunds

## Goal

A shop gives back one item, not the whole order.

## Steps

- [x] **A. Credits in the ledger.** A refund is a line of its own, never an edit of the sale.
- [ ] **B. Refund some items.** The shop picks the items and we add up their prices (D1). Needs A. Done when: a second refund never gives back more than what is left.
- [ ] **C. A limit per shop.** Above it, a manager says yes first (D2). Needs A.
- [ ] **D. Refund button.** In the back office, beside each item. Needs B.
- [ ] **E. Mail the receipt.** The customer gets the new total. Needs A.
- [ ] **F. Monthly report.** What each shop gave back, and why. Needs C, D.

## Follow-ups

- [ ] Remove the old refund form. Needs D.

## Decisions

- **D1. Prices as paid.** A later discount never changes a refund.
- **D2. 500 EUR by default.** Nine refunds out of ten are below 80 EUR.
