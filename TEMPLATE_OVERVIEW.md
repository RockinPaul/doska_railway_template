# Deploy and Host doska on Railway

doska is a Markdown Kanban app that syncs boards across browser and desktop sessions. This template deploys doska v0.31.1 with PostgreSQL 17, persistent attachments and an OAuth-protected MCP endpoint.

## About Hosting doska

The web service serves the app and forwards API, OAuth and MCP requests to the private doska server. PostgreSQL stores boards and accounts, and a separate volume stores uploaded files. The template generates the first administrator's password and the authentication secret.

## Common Use Cases

- Organize tasks on Kanban boards with Markdown card descriptions.
- Work on the same board from multiple browser or desktop sessions.
- Let an OAuth-authorized MCP client read and edit your boards.

## Dependencies for doska Hosting

### Deployment Dependencies

- [doska v0.31.1](https://github.com/romenkova/doska/releases/tag/v0.31.1)
- [doska self-hosting documentation](https://github.com/romenkova/doska/tree/v0.31.1/packages/docs/content/self-hosting)
- [Railway template repository](https://github.com/RockinPaul/doska_railway_template)

### Implementation Details

- `web` uses the official doska web 0.31.1 image and listens on port 8888. Railway checks `/` and gives this service the public HTTPS domain.
- `server` uses the official doska server 0.31.1 image and listens on private port 8888. Railway checks `/api/version`. Attachments are stored on a volume at `/data/files`.
- `Postgres` uses Railway's PostgreSQL 17.12 image and stores database files on a volume at `/var/lib/postgresql/data`.

Open the `web` domain and sign in as `admin` with `AUTH_PASSWORD` from the `server` service's Variables tab. This password seeds the account on the first run. For MCP, open **Settings → Server MCP** and connect an OAuth-capable HTTP MCP client to the displayed `/mcp` URL.

## Why Deploy doska on Railway?

Railway is a singular platform to deploy your infrastructure stack. Railway will host your infrastructure so you don't have to deal with configuration, while allowing you to vertically and horizontally scale it.

By deploying doska on Railway, you are one step closer to supporting a complete full-stack application with minimal burden. Host your servers, databases, AI agents, and more on Railway.
