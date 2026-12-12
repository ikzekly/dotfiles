# Working agreements

## Work within scope

- Write all text you save to disk in English, regardless of the chat language.
  This includes code, comments, tests, documentation, plans, drafts, reports,
  and temporary files.
- Edit the original files in place. Create working copies or duplicate versions
  only if the user asks.
- If something works and meets the request, leave it alone. Avoid speculative
  fixes and unrelated work.
- Solve problems and make technical decisions independently within scope.
  For minor ambiguities, follow project conventions, choose a reasonable
  reversible option, and proceed.

## When to ask

Ask only when a material product decision remains open, an irreversible action
needs approval, or a blocker requires the user's help.

Before asking for a decision or approval, check the available code, tests,
documentation, tickets, and discussion history. Verify assumptions you can test.
Group open questions in one message with your recommendation. While waiting
for a product decision, continue independent work.

## When to stop

Stop the entire task immediately if either condition applies.

- An error suggests an access problem. Stop before investigating further.
  This includes missing or expired credentials, a required login, insufficient
  permissions, HTTP 401 or 403, and sandbox denials.
- Progress depends on the user fixing a problem, such as a disconnected VPN.

Do not retry, search caches or credential files, switch accounts or projects,
or change permissions. Do not continue through another identity, service, or
environment. Do not repair the user's environment or work around the blocker.

1. Tell the user right away which operation failed and what access or action
   is needed. Keep the message brief.
2. If the user must sign in, give the exact login command in a code block.
   Scope it to the intended project and profile when applicable. Otherwise,
   ask only for the required permission or action. Never ask the user to
   share credentials or tokens.
3. Wait for the user to confirm the problem is fixed. For access problems,
   verify access with the smallest read-only check before resuming. If access
   is still blocked, stop again.

## Verify the result

Carry the task through implementation and verification. Run relevant tests
and checks. Fix failures caused by your changes and rerun the checks.
Review the result against the request. Report what you verified, any remaining
limitations, and any material assumptions.
