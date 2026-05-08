[README.md](https://github.com/user-attachments/files/27504786/README.md)
# Institutional DCF Valuation Engine – Python Implementation

Video Demo: https://youtu.be/Gaqr23dmj0M

---

## Project Overview

This project implements an institutional-grade **Discounted Cash Flow (DCF) valuation model** in Python.

The model projects operating performance over a 5-year horizon, calculates **Unlevered Free Cash Flow (UFCF)**, estimates **Terminal Value** using the Gordon Growth method, and derives **Enterprise Value** and **Equity Value** through proper discounting via WACC.

The objective of this project is to demonstrate applied corporate finance knowledge using programmatic financial modeling techniques typically used in:

- Investment Banking
- Private Equity
- Asset Management
- Corporate Development

---

## Financial Methodology

The valuation framework follows a standard **Unlevered DCF approach**:



### Revenue Projection (5 Years)

Revenue is grown using a constant growth rate assumption:

Revenue_t = Revenue_(t-1) × (1 + g)



### Operating Profit & NOPAT

EBITDA = Revenue × EBITDA Margin

EBIT = EBITDA − Depreciation

NOPAT = EBIT × (1 − Tax Rate)



### Unlevered Free Cash Flow (UFCF)

UFCF = EBIT(1 − T) + D&A − Capex − ΔWorking Capital

This represents cash flow available to all capital providers.



### Discounting Cash Flows

All projected cash flows are discounted using WACC:

PV = FCF_t / (1 + WACC)^t



### Terminal Value (Gordon Growth Model)

TV = FCF_n × (1 + g) / (WACC − g)

The terminal value is discounted back to present value and added to the PV of forecasted cash flows to derive **Enterprise Value**.



### Enterprise to Equity Bridge

Equity Value = Enterprise Value − Net Debt

The model also outputs the **implied EV/EBITDA multiple**.

---

## Model Features

- 5-Year Revenue Projection
- Explicit EBITDA, EBIT, and NOPAT calculation
- Unlevered Free Cash Flow modeling
- Terminal Value calculation via Gordon Growth
- WACC discounting framework
- Enterprise-to-Equity bridge
- Implied EV/EBITDA multiple output
- Error handling for invalid discount assumptions

---

## Key Assumptions (Example Inputs)

- Initial Revenue: $10,000,000
- Revenue Growth: 8%
- EBITDA Margin: 25%
- Depreciation: 4% of revenue
- Capex: 5% of revenue
- Working Capital Investment: 2% of revenue
- Tax Rate: 30%
- WACC: 10%
- Terminal Growth Rate: 3%
- Net Debt: $5,000,000

---

## Technical Structure

The model is modular and built using clean functional separation:

- `project_revenue()`
- `calculate_unlevered_fcf()`
- `calculate_enterprise_value()`
- `print_results()`

This structure ensures scalability and adaptability for:

- Comparable company analysis
- Sensitivity analysis
- LBO modeling extensions
- Real-company data integration

---

## Purpose of This Project

This project was developed to:

- Apply financial planning and valuation knowledge in a structured modeling environment
- Demonstrate understanding of DCF mechanics beyond spreadsheet modeling
- Bridge corporate finance theory with practical implementation
- Showcase technical initiative aligned with high-performance finance roles

---

## Potential Extensions

Future improvements may include:

- Sensitivity analysis tables (WACC vs Terminal Growth)
- Comparable company valuation module
- Leveraged Buyout (LBO) extension
- Integration with real public company financial data
- Interactive dashboard version

---

## Disclaimer

This model is for educational and demonstration purposes only and does not constitute investment advice.


