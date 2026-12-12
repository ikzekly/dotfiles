# Global instructions

## Stop on authentication or permission errors

- If a command or tool fails because of missing or expired credentials, a login requirement, or insufficient permissions (including HTTP 401 or 403 and sandbox denials), stop the entire task immediately. If the error suggests an access problem, pause before investigating further.
- Do not retry, search caches or credential files, switch accounts or projects, change permissions, or continue other steps through another identity, service, or environment.
- Tell me briefly which operation failed and what access is missing. If I need to sign in, give me the exact login command in a code block, scoped to the intended project and profile when applicable. Otherwise, ask only for the permission or action that is needed. Never ask me to paste credentials or tokens.
- Wait for me to confirm that access is ready. Verify access with the smallest read-only check before resuming. If access is still blocked, stop again.
