# /sharpen — Prompt Sharpener

Rewrite the user's rough input into a precise, actionable prompt before executing it.

## Instructions

The user has prefixed their request with `/sharpen`. Their raw input follows.

**Step 1 — Analyze the rough input:**
- What is the user actually trying to accomplish?
- What context from this project is relevant?
- What ambiguities exist that would cause a bad output?
- What would the ideal output look like?

**Step 2 — Output the sharpened prompt:**
Show the sharpened version clearly labeled:

> **Sharpened prompt:**
> [precise rewrite here]

**Step 3 — Ask for confirmation:**
Ask: "Run this? Or adjust first?"

Wait for a yes/go-ahead before executing.

## What makes a sharp prompt
- Starts with the desired output, not the process
- Includes relevant constraints (format, length, scope, where to save)
- References specific files, tools, or data sources by name
- Removes ambiguity about what "done" looks like
- Scoped to exactly what's needed — not over-engineered
