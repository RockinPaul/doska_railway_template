# Changelog

## 2026-12-27

- Updated the `server` and `web` images from doska v0.31.1 to v0.33.0.
- One database migration runs at the first start of `server`: `0025_schedule` adds four optional columns to cards (`deadline_time`, `start_date`, `start_time`, `deadline_tz`). Existing boards and cards are kept.
- New in doska: deadlines with a due time, a start date and a time zone, an "Add to calendar" `.ics` download, a theme setting under Settings → Appearance (the sidebar toggle is gone), and the MCP tools `create_card` and `update_card` take `deadlineTime`, `startDate`, `startTime` and `timeZone`. v0.31.3 and v0.33.0 also update dependencies with known vulnerabilities.
- No variable, port, healthcheck or volume changed. Upstream's nginx configuration and both Dockerfiles are the same in v0.33.0, so the gateway template is unchanged.

Rehearsed on Railway on 2026-12-27 with two one-click copies of the published template:

- **In place:** a copy on v0.31.1 got a second user, a board with a column and two cards (one written through MCP), a 4 KB attachment and a public share link. `server` and `web` were then redeployed from this version. Both healthchecks ran and passed, `/api/version` answered `0.33.0`, the database had 26 migrations and the four new columns, and everything was still there: both users signed in, the session token and the MCP access token issued before the upgrade still worked, the cards kept their numbers and deadlines, the attachment came back byte for byte and the share link still opened. An old card took a due time, a start date and a time zone, and MCP `create_card` accepted `deadlineTime`, `startDate` and `timeZone`.
- **Fresh:** a copy that started on this version with an empty database (the v0.31.1 server never started there). Sign-in, a second user, a board and card with the new schedule fields, an upload and the MCP OAuth flow (registration, authorization code with PKCE, token, 20 tools) all worked; a second user was refused someone else's board with 403.
- On both: the sync API, files, the admin API and `/mcp` return 401 without credentials, and a wrong password is refused.

## 2026-12-03

- Added a Railway deployment for doska v0.31.1 and PostgreSQL 17.12.
- Configured the public nginx gateway to resolve the private server at request time and preserve same-origin API, OAuth and MCP traffic.
- Added generated administrator and database credentials, healthchecks for web and server, and persistent volumes for boards and attachments.

## Upgrading an existing deployment

1. Back up the database and attachment volumes.
2. Test the new doska version against a copy of the deployment. Update the server and web Dockerfile pins together.
3. Check startup migrations, sign-in, sync and file access after redeploying. Restore the matching backups if a database migration prevents rollback.
