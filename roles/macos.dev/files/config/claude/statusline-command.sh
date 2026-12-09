#!/bin/sh
input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "Unknown Model"')

total_in=$(echo "$input" | jq -r '.context_window.total_input_tokens // 0')
total_out=$(echo "$input" | jq -r '.context_window.total_output_tokens // 0')
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
remaining_pct=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')

if [ -n "$used_pct" ]; then
    ctx=$(printf "ctx: %.0f%% used" "$used_pct")
elif [ -n "$remaining_pct" ]; then
    ctx=$(printf "ctx: %.0f%% remaining" "$remaining_pct")
else
    ctx="ctx: -"
fi

tokens=$(printf "tokens: %d in / %d out" "$total_in" "$total_out")

printf "%s | %s | %s" "$model" "$tokens" "$ctx"
