# Changelog

All notable changes to this project. The plugin version is the `<release>` value in
`bijphgrPublicationCertificate/version.xml`.

## 1.3.0 – 2026-12-18

- **Revoke certificate.** Managers and administrators can revoke any issued certificate from its detail
  page, with a required reason (3–500 characters). The public verification page shows it as revoked
  (date only), the author's download link returns 410, and no e-mail is sent.
- Revocation is sticky: unpublishing/republishing, metadata corrections, queued jobs, resend and regenerate
  cannot undo it. **Reinstate certificate** restores it (valid if the article is published, otherwise
  withdrawn) and resumes normal processing.
- Dashboard: *Revoked* tile and status filter; revoked certificates are excluded from "needs attention",
  bulk retry and bulk release. Reason, user and time are recorded in the activity log.
- No database migration. Revoked is a new value of the existing status column.

## 1.2.1 – 2026-12-17

- Certificate header: the journal name is now bold, smaller and always on **one line** (the font size
  adapts to the name's length), the tagline sits directly beneath it, and the name, tagline and
  certificate number rest just above the green rule.
- Very long journal names wrap upward instead of colliding with the rule; "Revision N" no longer crowds the rule.

## 1.2.0 – 2026-11-21

- **Certificates dashboard** for managers, administrators and editors: summary tiles, search and filters,
  per-certificate detail page with plain-language next steps, all PDF versions, and an activity log.
- Actions: resend e-mail, regenerate certificate, retry all failed e-mails, issue held certificates.
  Actions are POST-only, CSRF-protected and audited with the acting user.
- Sidebar menu entry and a "Certificates" link on the plugin list.
- Resend refuses withdrawn, in-progress, unpublished and no-recipient cases instead of failing silently.

## 1.1.0 – 2026-11-20

First complete release, rebuilt from the Phase 1 scaffold for OJS 3.5 / PHP 8.2.

- Issues a branded PDF Certificate of Publication when an article becomes publicly available, and e-mails the
  corresponding author a secure download link (background job with retries).
- Public verification page opened by the certificate's QR code; withdrawn when an article is unpublished.
- Private storage, expiring download links, integrity check, audit log, sequential certificate numbers.
- Automatic new revision when published metadata changes.
- Settings: publisher, signatory name/title, signature image, numbering prefix, link lifetime, e-mail template.
