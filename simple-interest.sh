#!/usr/bin/env bash
# Calculate simple interest: principal * annual rate * time / 100.
read -rp 'Enter the principal amount: ' principal
read -rp 'Enter the annual rate of interest (%): ' rate
read -rp 'Enter the time period (years): ' time
for value in "$principal" "$rate" "$time"; do
  if ! [[ "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo 'Please enter nonnegative numbers.' >&2
    exit 1
  fi
done
awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {printf "Simple interest: %.2f\n", p*r*t/100}'
