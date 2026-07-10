# AdsPilot

AdsPilot is a self-hosted foundation for AI-assisted Google Ads operations.

It keeps the parts that matter for an ads-operations product:

- Google Ads account, campaign, keyword, and performance operations.
- Pluggable AI providers for structured recommendations and ad-workflow assistance.
- Site and keyword evaluation signals.
- Recommendation APIs that turn collected signals into reviewable actions.
- PostgreSQL and Redis-compatible service dependencies.

## Scope of this baseline

This repository is intentionally a backend-first baseline. It does **not** include a hosted SaaS shell, subscription billing, marketing site, managed-auth product, Firebase deployment files, Cloud Run deployment scripts, or copied UI/template projects.

The remaining services are designed to be composed behind your own API gateway or product interface:

| Service | Responsibility |
| --- | --- |
| `adscenter` | Google Ads integrations and ads-operation APIs |
| `aicore` | Provider-agnostic AI service boundary |
| `siterank` | Site, keyword, and evaluation signals |
| `recommendations` | Action recommendations from operational signals |

## Quick start

Requirements:

- Go `1.25.1` or newer
- Docker Compose (optional; for local PostgreSQL and Redis)
- Google Ads API credentials for live AdsCenter calls

```bash
cp .env.example .env
docker compose up -d postgres redis
go work sync
make validate
```

Start an individual service from its module directory:

```bash
cd services/aicore && go run .
cd services/adscenter && go run .
```

## Configuration

The checked-in [`.env.example`](.env.example) contains placeholders only. Keep real credentials in an ignored `.env` file or your secret manager.

## Development checks

```bash
make validate
make fmt
```

`make validate` compiles and tests the four retained services. It does not make live Google Ads, AI-provider, or database calls.

## License

MIT. The repository retains the upstream MIT notice required for the code lineage; AdsPilot-specific changes are copyright Linming.
