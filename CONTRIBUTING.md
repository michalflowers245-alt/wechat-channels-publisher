# Contributing

Report reproducible issues through GitHub Issues. Include the macOS version, browser window size and scaling, the failing step, and a redacted error description. Do not attach browser profiles, cookies, login screenshots, customer content, or account information.

For code changes:

1. Build the Swift helpers with `bash scripts/build.sh`.
2. Check window discovery, click/scroll helpers, screenshot capture, and local file selection in a test account or a safe preview.
3. Do not publish real content while testing. Any live publication needs the account owner's explicit authorization for that content.
4. Update `README.md`, `LICENSE-SCOPE.md`, and `CHANGELOG.md` when behavior or requirements change.

Changes that depend on Doubao or WeChat UI should include a redacted screenshot or step description so the coordinate assumptions can be reviewed without exposing account data.
