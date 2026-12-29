from billing.refund import receipt, refund_all, refund_lines
from tests.shop import NOW, an_order, empty_ledger


def test_one_item_gives_its_price_back():
    order = an_order(mug=1200, poster=2500)
    ledger = empty_ledger()
    refund = refund_lines(order, ["mug"], ledger, NOW)
    assert refund.cents == 1200
    assert ledger.balance(order.customer_id) == 1200


def test_the_whole_order_gives_back_what_is_left():
    order = an_order(mug=1200, poster=2500)
    ledger = empty_ledger()
    refund_lines(order, ["mug"], ledger, NOW)
    assert refund_all(order, ledger, NOW).cents == 2500


def test_a_receipt_names_the_order():
    refund = refund_all(an_order(mug=1200), empty_ledger(), NOW)
    assert receipt(refund).startswith("Refund of 12.00 EUR")
