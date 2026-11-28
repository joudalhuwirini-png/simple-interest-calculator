#!/bin/bash
# Calculate simple interest.
read -rp 'Enter principal: ' p
read -rp 'Enter rate of interest (%): ' r
read -rp 'Enter time period (years): ' t
awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN {printf "Simple interest: %.2f\n", p*r*t/100}'
