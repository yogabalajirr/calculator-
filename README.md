# Simple Interest Calculator

A simple interest calculator works out the interest earned or paid on a fixed amount of money (the principal), using a fixed interest rate over a set period of time. It helps users plan savings, loans and investments.

## Formula

```
Simple Interest (SI) = (P × R × T) / 100
Total Amount (A)     = P + SI
```

| Symbol | Meaning | Example |
|--------|---------|---------|
| **P** | Principal: the starting amount | 10,000 |
| **R** | Rate of interest per year, in % | 5 |
| **T** | Time period, in years | 2 |

## Example

For a principal of **10,000** at **5%** per year for **2 years**:

```
SI = (10000 × 5 × 2) / 100 = 1,000
A  = 10000 + 1000         = 11,000
```

## Features

- Takes the principal, the annual interest rate and the time period as input
- Calculates the simple interest
- Shows the total amount (principal + interest)
- Rejects invalid inputs, such as negative or empty values

## How to Use

1. Enter the **principal** amount.
2. Enter the annual **rate of interest** (%).
3. Enter the **time period** in years.
4. Click **Calculate** to see the simple interest and the total amount.

## Sample Code (Python)

```python
def simple_interest(principal, rate, time):
    return (principal * rate * time) / 100

p = float(input("Enter principal: "))
r = float(input("Enter annual rate of interest (%): "))
t = float(input("Enter time (years): "))

si = simple_interest(p, r, t)
print(f"Simple Interest: {si:.2f}")
print(f"Total Amount: {p + si:.2f}")
```

## Technologies

- HTML, CSS and JavaScript for a web version, or Python for a command-line version
- Git and GitHub for version control

## Author

Yoga Balaji
