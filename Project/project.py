def main():
    initial_revenue = 10_000_000
    revenue_growth_rate = 0.08
    ebitda_margin = 0.25
    depreciation_pct = 0.04
    tax_rate = 0.30
    capex_percent = 0.05
    wc_percent = 0.02
    discount_rate = 0.10
    terminal_growth_rate = 0.03
    net_debt = 5_000_000
    projection_years = 5



    revenues = project_financials(initial_revenue, revenue_growth_rate, projection_years)

    fcf_list = []
    for revenue in revenues:
        fcf = calculate_free_cash_flow(
            revenue,
            ebitda_margin,
            depreciation_pct,
            tax_rate,
            capex_percent,
            wc_percent
        )
        fcf_list.append(fcf)


    dcf_value = calculate_dcf(fcf_list, discount_rate)
    terminal_value = calculate_terminal_value(
        fcf_list[-1],
        discount_rate,
        terminal_growth_rate
    )

    discounted_terminal_value = terminal_value / ((1 + discount_rate) ** projection_years)

    enterprise_value = dcf_value + discounted_terminal_value
    equity_value = enterprise_value - net_debt
    final_year_ebitda = revenues[-1] * ebitda_margin
    implied_multiple = enterprise_value / final_year_ebitda

    if final_year_ebitda != 0:
        implied_multiple = enterprise_value / final_year_ebitda
    else:
        implied_multiple = 0


    print("---- Valuation Summary ----")
    print(f"Enterprise Value: ${enterprise_value:,.2f}")
    print(f"Equity Value: ${equity_value:,.2f}")
    print(f"Implied EV/EBITDA Multiple: {implied_multiple:.2f}x")

    print("\n--- Sensitivity Analysis (Terminal Value) ---")

    wacc_range = [0.09, 0.10, 0.11]
    growth_range = [0.02, 0.03, 0.04]

    sensitivity = sensitivity_analysis(
        fcf_list[-1],
        wacc_range,
        growth_range,
        projection_years
    )

    for key, value in sensitivity.items():
        print(f"WACC: {key[0]:.2%}, Growth: {key[1]:.2%} → TV: ${value:,.2f}")


def project_financials(initial_revenue, growth_rate, years):

    revenues = []
    current_revenue = initial_revenue

    for _ in range(years):
        current_revenue *= (1 + growth_rate)
        revenues.append(current_revenue)

    return revenues


def calculate_free_cash_flow(revenue, ebitda_margin, tax_rate, depreciation_pct, capex_pct, wc_pct):

    ebitda = revenue * ebitda_margin

    depreciation = revenue * depreciation_pct
    ebit = ebitda - depreciation

    nopat = ebit * (1 - tax_rate)
    capex = revenue * capex_pct
    change_wc = revenue * wc_pct

    fcf = nopat + depreciation - capex - change_wc
    return fcf


def calculate_dcf(fcf_list, discount_rate):

    if discount_rate <= 0:
        raise ValueError("Discount rate must be greater than zero.")

    total_value = 0

    for year, fcf in enumerate(fcf_list, start=1):
        total_value += fcf / ((1 + discount_rate) ** year)

    return total_value


def calculate_terminal_value(last_fcf, discount_rate, terminal_growth):
    if discount_rate <= terminal_growth:
        raise ValueError("Discount rate must be greater than terminal growth rate.")

    return (last_fcf * (1 + terminal_growth)) / (discount_rate - terminal_growth)

def sensitivity_analysis(last_fcf, discount_rates, terminal_growth_rates, years):

    results = {}

    for wacc in discount_rates:
        for g in terminal_growth_rates:
            if wacc > g:
                tv = calculate_terminal_value(last_fcf, wacc, g)
                discounted_tv = tv / ((1 + wacc) ** years)
                results[(wacc, g)] = discounted_tv

    return results


if __name__ == "__main__":
    main()
