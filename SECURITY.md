# Security policy

This plugin issues documents and sends e-mail on behalf of a journal, so security reports are taken seriously.

## Reporting a vulnerability

Please **do not open a public issue** for a security problem. Use GitHub's private reporting instead:
**Security tab → Report a vulnerability** on this repository. Include the plugin version, the OJS version,
and the steps to reproduce.

## What the plugin already does

- Certificate PDFs are stored under `files_dir`, outside the web root, and are only served through the plugin.
- Download links carry a 256-bit random token; only its SHA-256 hash is stored. Verification links use a separate
  160-bit token. Certificate numbers are sequential and are **not** treated as secrets.
- Expired, withdrawn, revoked or unknown links never reveal whether a certificate exists beyond a generic response.
- PDF integrity is checked against a stored SHA-256 hash before every download.
- Dashboard actions are POST-only with CSRF protection and are recorded in an append-only audit log.
- E-mail template values are HTML-escaped.

## Supported versions

Only the latest release receives fixes.
