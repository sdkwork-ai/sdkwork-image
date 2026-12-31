# SDKWork Image App SDK

This SDK family is generated from the `sdkwork-image-app-api` authority contract for `/app/v3/api`.

## Contract

- SDK family: `sdkwork-image-app-sdk`
- API authority: `sdkwork-image-app-api`
- API prefix: `/app/v3/api`
- Audience: app, desktop, mobile, H5, and user-facing image clients
- Auth mode: `Authorization: Bearer <auth_token>` plus `Access-Token: <access_token>` for protected operations
- Request context: server middleware resolves `AppRequestContext`; clients must not send `X-Request-Id`

## Generation

Run from `sdkwork-image`:

```powershell
node .\sdks\materialize-image-v3-openapi-boundaries.mjs
.\sdks\sdkwork-image-app-sdk\bin\generate-sdk.ps1
```

The wrapper calls `..\sdkwork-sdk-generator\bin\sdkgen.js` with `--standard-profile sdkwork-v3`.

## SDKWork Documentation Contract

Domain: content
Capability: image-app-sdk
Package type: sdk-family
Status: standard

### Public API

Public exports are declared in `specs/component.spec.json` under `contracts.publicExports`.

### Required SDK Surface

- None declared in `specs/component.spec.json`.

### Configuration

Configuration keys and runtime entrypoints are declared in `specs/component.spec.json`.

### SaaS/Private/Local Behavior

This module follows the canonical standards linked from `specs/component.spec.json`, including deployment and runtime configuration rules where applicable.

### Security

Do not add secrets, live tokens, manual auth headers, or app-local credential handling to this module.

### Extension Points

Extension points are limited to declared public exports, runtime entrypoints, SDK clients, events, and config keys.

### Verification

- `powershell -NoProfile -Command "Get-Content specs/component.spec.json -Raw | ConvertFrom-Json | Out-Null"`

### Owner And Status

Owner and lifecycle status are tracked in `specs/component.spec.json`.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=aaa9155d130b2a2158fa5b281f7c375949dc450a4a53ee1a26d76ce3cc0912fd template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork Image App API SDK |
| SDK family | `sdkwork-image-app-sdk` |
| SDK owner | `sdkwork-image` |
| API authority | `sdkwork-image-app-api` |
| Surface | `app-api` |
| API prefix | `/app/v3/api` |
| Protocol | `http-openapi` |
| Auth | dual-token |
| Primary client | `see generated README` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `image.assets` | `list` | `GET /app/v3/api/image/assets` | dual-token | `image.assets.list` | Assets list. |
| `image.assets` | `retrieve` | `GET /app/v3/api/image/assets/{assetId}` | dual-token | `image.assets.retrieve` | Assets retrieve. |
| `image.editTasks` | `create` | `POST /app/v3/api/image/edit_tasks` | dual-token | `image.editTasks.create` | Edit Tasks create. |
| `image.editTasks` | `retrieve` | `GET /app/v3/api/image/edit_tasks/{taskId}` | dual-token | `image.editTasks.retrieve` | Edit Tasks retrieve. |
| `image.galleries` | `list` | `GET /app/v3/api/image/galleries` | dual-token | `image.galleries.list` | Galleries list. |
| `image.galleries` | `retrieve` | `GET /app/v3/api/image/galleries/{galleryId}` | dual-token | `image.galleries.retrieve` | Galleries retrieve. |
| `image.galleries.items` | `create` | `POST /app/v3/api/image/galleries/{galleryId}/items` | dual-token | `image.galleries.items.create` | Galleries items create. |
| `image.generations` | `list` | `GET /app/v3/api/image/generations` | dual-token | `image.generations.list` | Generations list. |
| `image.generations` | `create` | `POST /app/v3/api/image/generations` | dual-token | `image.generations.create` | Generations create. |
| `image.generations` | `retrieve` | `GET /app/v3/api/image/generations/{generationId}` | dual-token | `image.generations.retrieve` | Generations retrieve. |
| `image.generations` | `cancel` | `POST /app/v3/api/image/generations/{generationId}/cancel` | dual-token | `image.generations.cancel` | Generations cancel. |
| `image.generations` | `refresh` | `POST /app/v3/api/image/generations/{generationId}/refresh` | dual-token | `image.generations.refresh` | Generations refresh. |
| `image.presets` | `list` | `GET /app/v3/api/image/presets` | dual-token | `image.presets.list` | Presets list. |
| `image.presets` | `retrieve` | `GET /app/v3/api/image/presets/{presetId}` | dual-token | `image.presets.retrieve` | Presets retrieve. |

### Language Packages

| Language | Package | Install | Workspace | Status |
| --- | --- | --- | --- | --- |
| TypeScript | `@sdkwork/image-app-sdk` | `npm install @sdkwork/image-app-sdk` | `sdkwork-image-app-sdk-typescript` | materialized |

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [image-app-sdk-integration/SKILL.md](skills/image-app-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))
- Generated language READMEs: `sdkwork-image-app-sdk-typescript/generated/server-openapi/README.md`

### Regenerate And Verify

Run from the repository root:

```bash
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
