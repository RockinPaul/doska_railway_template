# doska Railway template

[doska](https://github.com/romenkova/doska) is a Markdown Kanban app with board sync across clients and an OAuth-protected MCP server. This template runs doska v0.31.1 and PostgreSQL 17 on Railway.

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/doska)

## First sign-in

1. Open the public domain of the `web` service.
2. Sign in as `admin` with the generated `AUTH_PASSWORD` from the `server` service's Variables tab.
3. Create a board and add a card. Open the same board in a second signed-in session to see edits sync.

The server seeds the administrator on first boot. The password variable is a seed, so editing it after the first boot leaves the existing account's password in place. Keep `AUTH_SECRET` stable across redeploys.

## Services

| Service | Source | Storage |
| --- | --- | --- |
| `web` | `web/Dockerfile`, upstream doska web 0.31.1 with nginx | Serves the SPA and proxies API, OAuth and MCP requests over the private network |
| `server` | `server/Dockerfile`, upstream doska server 0.31.1 | Attachments on a volume at `/data/files` |
| `Postgres` | `ghcr.io/railwayapp-templates/postgres-ssl:17.12` | Board data and accounts on a volume at `/var/lib/postgresql/data` |

Only `web` has a public domain. The `web` healthcheck uses `/`. The `server` healthcheck uses `/api/version` once database migrations and account setup have completed. nginx uses the container's DNS resolvers to follow the server's private address across redeploys.

## Variables

| Service | Variable | Default or source |
| --- | --- | --- |
| `web` | `PORT` | 8888 |
| `web` | `DOSKA_SERVER_URL` | References the server's private domain and port |
| `server` | `PORT` | 8888 |
| `server` | `BASE_URL` | HTTPS URL of the web service's public domain |
| `server` | `DATABASE_URL` | References the Postgres service's private domain and generated password |
| `server` | `AUTH_PASSWORD` | Generated 24-character bootstrap password |
| `server` | `AUTH_SECRET` | Generated 48-character session signing secret |
| `Postgres` | `PGDATA` | `pgdata` under the mounted volume |
| `Postgres` | `POSTGRES_PASSWORD` | Generated database password |

The server image defaults to `AUTH_LOGIN=admin`, `ALWAYS_AUTH=true` and `HOST=::`.

## Connect an MCP client

In doska, open **Settings → Server MCP**. Use the displayed URL ending in `/mcp` with an HTTP MCP client that supports OAuth. Sign in to authorize access to your boards. For Claude Code, replace `your-doska-domain` with the web service's public hostname.

```sh
claude mcp add --transport http doska https://your-doska-domain/mcp
```

Changing the public hostname also requires updating `BASE_URL` so MCP discovery advertises the same HTTPS origin.

## Operating and upgrading

Back up the Postgres and attachments volumes together. Test upstream doska upgrades in a separate deployment before updating both Dockerfile pins. The server applies database migrations at startup, so keep a pre-upgrade backup for rollback.

The default deployment uses local attachments and username/password sign-in. The [upstream self-hosting guide](https://github.com/romenkova/doska/tree/v0.31.1/packages/docs/content/self-hosting) covers optional S3 storage and OIDC. Turning on a public board share link makes that board available to anyone with the link.

The nginx configuration and doska icon are adapted or copied from upstream under its [MIT license](LICENSE).
