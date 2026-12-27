# Changelog

## 2026-12-27

- Updated the `server` and `web` images from doska v0.31.1 to v0.33.0.
- One database migration runs at the first start of `server`: `0025_schedule` adds four optional columns to cards (`deadline_time`, `start_date`, `start_time`, `deadline_tz`). Existing boards and cards are kept.
- New in doska: deadlines with a due time, a start date and a time zone, an "Add to calendar" `.ics` download, a theme setting under Settings → Appearance (the sidebar toggle is gone), and the MCP tools `create_card` and `update_card` take `deadlineTime`, `startDate`, `startTime` and `timeZone`. v0.31.3 and v0.33.0 also update dependencies with known vulnerabilities.
- No variable, port, healthcheck or volume changed. Upstream's nginx configuration and both Dockerfiles are the same in v0.33.0, so the gateway template is unchanged.

## 2026-12-03

- Added a Railway deployment for doska v0.31.1 and PostgreSQL 17.12.
- Configured the public nginx gateway to resolve the private server at request time and preserve same-origin API, OAuth and MCP traffic.
- Added generated administrator and database credentials, healthchecks for web and server, and persistent volumes for boards and attachments.

## Upgrading an existing deployment

1. Back up the database and attachment volumes.
2. Test the new doska version against a copy of the deployment. Update the server and web Dockerfile pins together.
3. Check startup migrations, sign-in, sync and file access after redeploying. Restore the matching backups if a database migration prevents rollback.
