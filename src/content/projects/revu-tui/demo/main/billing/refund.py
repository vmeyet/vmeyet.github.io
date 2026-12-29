"""Gives money back to a customer."""

from dataclasses import dataclass
from datetime import datetime, timedelta

from billing.ledger import Ledger
from billing.order import Order

REFUND_WINDOW = timedelta(days=30)


class RefundRefused(Exception):
    """Says why, in words the shop can show."""


@dataclass(frozen=True)
class Refund:
    order_id: str
    cents: int


def is_too_late(order: Order, now: datetime) -> bool:
    return now - order.paid_at > REFUND_WINDOW


def refund_all(
    order: Order, ledger: Ledger, now: datetime
) -> Refund:
    """Gives the whole order back."""
    if is_too_late(order, now):
        raise RefundRefused("the order is over 30 days old")
    refund = Refund(order.id, order.total_cents)
    ledger.credit(order.customer_id, refund.cents)
    return refund


def is_full(refund: Refund, order: Order) -> bool:
    return refund.cents == order.total_cents


def in_euros(cents: int) -> str:
    return f"{cents // 100}.{cents % 100:02} EUR"


def receipt(refund: Refund) -> str:
    amount = in_euros(refund.cents)
    return f"Refund of {amount}, order {refund.order_id}"
