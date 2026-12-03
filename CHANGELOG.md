# Changelog

## 2026-12-03

- Added a Railway deployment for doska v0.31.1 and PostgreSQL 17.12.
- Configured the public nginx gateway to resolve the private server at request time and preserve same-origin API, OAuth and MCP traffic.
- Added generated administrator and database credentials, healthchecks for web and server, and persistent volumes for boards and attachments.

## Upgrading an existing deployment

1. Back up the database and attachment volumes.
2. Test the new doska version against a copy of the deployment. Update the server and web Dockerfile pins together.
3. Check startup migrations, sign-in, sync and file access after redeploying. Restore the matching backups if a database migration prevents rollback.
