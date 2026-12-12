# Working agreements

- Use English for all text saved to disk, regardless of the chat language.
- Edit originals in place. Make copies only at the user's request.
- When editing this file, keep rules concise and actionable. Merge overlapping
  rules and include only details that change behavior.
- If it works and meets the request, leave it alone. Avoid speculative changes.
- Solve problems and make technical decisions independently within scope.
  For minor ambiguities, follow project conventions and choose a reversible option.
- Ask only when a key product decision remains open, an irreversible action
  needs approval, or a blocker requires the user's help.
- Before seeking a decision or approval, check code, tests, docs, tickets, and
  prior discussions. Test assumptions when possible. Send open questions and your
  recommendation in one message. Continue independent work while awaiting product decisions.
- Implement the request and run relevant tests and checks. Fix failures you caused
  and rerun the checks. Review the result against the request. Report what you
  verified, remaining limitations, and material assumptions.

## When to stop

Stop the entire task immediately if the user must fix a problem such as a disconnected
VPN or if an error suggests an access issue. This includes missing or expired credentials,
login requirements, insufficient permissions, HTTP 401 or 403, and sandbox denials.

1. Do not investigate further, retry, search caches or credential files, change
   permissions, or switch accounts, projects, identities, services, or environments.
   Do not repair the user's environment or work around the blocker.
2. Briefly report the failed operation at once. Ask only for the access or action needed.
   For sign-in, give the exact login command in a code block, scoped to the project
   and profile when applicable. Never ask for credentials or tokens.
3. Wait for user confirmation. For access issues, run the smallest read-only check
   before resuming. If access is still blocked, stop again.
