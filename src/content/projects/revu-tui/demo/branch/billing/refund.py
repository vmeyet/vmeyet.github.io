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
    skus: tuple[str, ...] = ()


def is_too_late(order: Order, now: datetime) -> bool:
    return now - order.paid_at > REFUND_WINDOW


def left_to_refund(order: Order, ledger: Ledger) -> int:
    return order.total_cents - ledger.refunded_cents(order.id)


def refund_lines(
    order: Order, skus: list[str], ledger: Ledger, now: datetime
) -> Refund:
    """Gives back the price of some items of an order."""
    if is_too_late(order, now):
        raise RefundRefused("the order is over 30 days old")
    lines = [line for line in order.lines if line.sku in skus]
    if not lines:
        raise RefundRefused("none of these items is in the order")
    cents = sum(line.price_cents for line in lines)
    if cents > left_to_refund(order, ledger):
        raise RefundRefused("more than what is left to refund")
    refund = Refund(order.id, cents, tuple(skus))
    ledger.credit(order.customer_id, refund.cents)
    return refund


def refund_all(
    order: Order, ledger: Ledger, now: datetime
) -> Refund:
    """Gives back all that is left of the order."""
    if is_too_late(order, now):
        raise RefundRefused("the order is over 30 days old")
    refund = Refund(order.id, left_to_refund(order, ledger))
    ledger.credit(order.customer_id, refund.cents)
    return refund


def is_full(refund: Refund, order: Order) -> bool:
    return refund.cents == order.total_cents


def in_euros(cents: int) -> str:
    return f"{cents // 100}.{cents % 100:02} EUR"


def receipt(refund: Refund) -> str:
    amount = in_euros(refund.cents)
    if refund.skus:
        return f"Refund of {amount}, {len(refund.skus)} items"
    return f"Refund of {amount}, order {refund.order_id}"
