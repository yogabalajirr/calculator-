#!/bin/bash
# Simple Interest Calculator
# Asks for the principal, rate of interest and time period,
# then calculates the simple interest and the total amount.
#
# Formula: Simple Interest = (Principal * Rate * Time) / 100

echo "Enter the principal:"
read -r principal

echo "Enter the rate of interest per year (%):"
read -r rate

echo "Enter the time period (years):"
read -r time

# Check that each input is a non-negative number (decimals allowed)
for value in "$principal" "$rate" "$time"; do
  if ! [[ "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Error: '$value' is not a valid number. Please enter non-negative numbers only."
    exit 1
  fi
done

# awk is used so decimal values are calculated correctly
simple_interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total_amount=$(awk -v p="$principal" -v si="$simple_interest" 'BEGIN { printf "%.2f", p + si }')

echo "The simple interest is: $simple_interest"
echo "The total amount is: $total_amount"
