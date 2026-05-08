from project import (
    project_financials,
    calculate_free_cash_flow,
    calculate_dcf,
    calculate_terminal_value
)


def test_project_financials():
    revenues = project_financials(100, 0.10, 3)

    assert round(revenues[0], 2) == 110.00
    assert round(revenues[1], 2) == 121.00
    assert round(revenues[2], 2) == 133.10


def test_calculate_free_cash_flow():
    revenue = 1000
    ebitda_margin = 0.20
    depreciation_pct = 0.04
    tax_rate = 0.30
    capex_pct = 0.05
    wc_pct = 0.02

    fcf = calculate_free_cash_flow(
        revenue,
        ebitda_margin,
        depreciation_pct,
        tax_rate,
        capex_pct,
        wc_pct
    )

    assert fcf > 0


def test_calculate_dcf():
    fcf_list = [100, 100, 100]
    discount_rate = 0.10

    dcf = calculate_dcf(fcf_list, discount_rate)

    expected = (
        100 / 1.1 +
        100 / (1.1 ** 2) +
        100 / (1.1 ** 3)
    )

    assert round(dcf, 2) == round(expected, 2)


def test_calculate_terminal_value():
    last_fcf = 100
    discount_rate = 0.10
    terminal_growth = 0.03

    tv = calculate_terminal_value(last_fcf, discount_rate, terminal_growth)

    expected = (100 * 1.03) / (0.10 - 0.03)

    assert round(tv, 2) == round(expected, 2)
