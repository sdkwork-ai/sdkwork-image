# SDKWork Image Backend SDK

This SDK family is generated from the `sdkwork-image-backend-api` authority contract for `/backend/v3/api`.

## Contract

- SDK family: `sdkwork-image-backend-sdk`
- API authority: `sdkwork-image-backend-api`
- API prefix: `/backend/v3/api`
- Audience: backend consoles, operators, image control-plane integrations, and admin automation
- Auth mode: `Authorization: Bearer <auth_token>` plus `Access-Token: <access_token>`
- Request context: server middleware resolves `AppRequestContext`; clients must not send `X-Request-Id`

## Generation

Run from `sdkwork-image`:

```powershell
node .\sdks\materialize-image-v3-openapi-boundaries.mjs
.\sdks\sdkwork-image-backend-sdk\bin\generate-sdk.ps1
```

The wrapper calls `..\sdkwork-sdk-generator\bin\sdkgen.js` with `--standard-profile sdkwork-v3`.

## SDKWork Documentation Contract

Domain: content
Capability: image-backend-sdk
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
<!-- sdkwork-docs:hash=e761b99bb168419d6bbbfbfbfe96e4b60374cb27fc6cb2c5206cc854d246faf1 template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork Image Backend API SDK |
| SDK family | `sdkwork-image-backend-sdk` |
| SDK owner | `sdkwork-image` |
| API authority | `sdkwork-image-backend-api` |
| Surface | `backend-api` |
| API prefix | `/backend/v3/api` |
| Protocol | `http-openapi` |
| Auth | dual-token |
| Primary client | `see generated README` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `image.assets` | `list` | `GET /backend/v3/api/image/assets` | dual-token | `image.assets.list` | Assets list. |
| `image.assets` | `retrieve` | `GET /backend/v3/api/image/assets/{assetId}` | dual-token | `image.assets.retrieve` | Assets retrieve. |
| `image.assets` | `update` | `PATCH /backend/v3/api/image/assets/{assetId}` | dual-token | `image.assets.update` | Assets update. |
| `image.assets` | `delete` | `DELETE /backend/v3/api/image/assets/{assetId}` | dual-token | `image.assets.delete` | Assets delete. |
| `image.editTasks` | `list` | `GET /backend/v3/api/image/edit_tasks` | dual-token | `image.editTasks.list` | Edit Tasks list. |
| `image.editTasks` | `retrieve` | `GET /backend/v3/api/image/edit_tasks/{taskId}` | dual-token | `image.editTasks.retrieve` | Edit Tasks retrieve. |
| `image.galleries` | `list` | `GET /backend/v3/api/image/galleries` | dual-token | `image.galleries.list` | Galleries list. |
| `image.galleries` | `create` | `POST /backend/v3/api/image/galleries` | dual-token | `image.galleries.create` | Galleries create. |
| `image.galleries` | `retrieve` | `GET /backend/v3/api/image/galleries/{galleryId}` | dual-token | `image.galleries.retrieve` | Galleries retrieve. |
| `image.galleries` | `update` | `PATCH /backend/v3/api/image/galleries/{galleryId}` | dual-token | `image.galleries.update` | Galleries update. |
| `image.galleries` | `delete` | `DELETE /backend/v3/api/image/galleries/{galleryId}` | dual-token | `image.galleries.delete` | Galleries delete. |
| `image.galleries.items` | `list` | `GET /backend/v3/api/image/galleries/{galleryId}/items` | dual-token | `image.galleries.items.list` | Galleries items list. |
| `image.galleries.items` | `create` | `POST /backend/v3/api/image/galleries/{galleryId}/items` | dual-token | `image.galleries.items.create` | Galleries items create. |
| `image.galleries.items` | `delete` | `DELETE /backend/v3/api/image/galleries/{galleryId}/items/{itemId}` | dual-token | `image.galleries.items.delete` | Galleries items delete. |
| `image.generations` | `list` | `GET /backend/v3/api/image/generations` | dual-token | `image.generations.list` | Generations list. |
| `image.generations` | `retrieve` | `GET /backend/v3/api/image/generations/{generationId}` | dual-token | `image.generations.retrieve` | Generations retrieve. |
| `image.generations` | `cancel` | `POST /backend/v3/api/image/generations/{generationId}/cancel` | dual-token | `image.generations.cancel` | Generations cancel. |
| `image.generations` | `refresh` | `POST /backend/v3/api/image/generations/{generationId}/refresh` | dual-token | `image.generations.refresh` | Generations refresh. |
| `image.generations` | `retry` | `POST /backend/v3/api/image/generations/{generationId}/retry` | dual-token | `image.generations.retry` | Generations retry. |
| `image.presets` | `list` | `GET /backend/v3/api/image/presets` | dual-token | `image.presets.list` | Presets list. |
| `image.presets` | `create` | `POST /backend/v3/api/image/presets` | dual-token | `image.presets.create` | Presets create. |
| `image.presets` | `retrieve` | `GET /backend/v3/api/image/presets/{presetId}` | dual-token | `image.presets.retrieve` | Presets retrieve. |
| `image.presets` | `update` | `PATCH /backend/v3/api/image/presets/{presetId}` | dual-token | `image.presets.update` | Presets update. |
| `image.presets` | `delete` | `DELETE /backend/v3/api/image/presets/{presetId}` | dual-token | `image.presets.delete` | Presets delete. |
| `image.providerWebhooks` | `create` | `POST /backend/v3/api/image/provider_webhooks/{providerCode}` | dual-token | `image.providerWebhooks.create` | Provider Webhooks receive. |

### Language Packages

| Language | Package | Install | Workspace | Status |
| --- | --- | --- | --- | --- |
| TypeScript | `@sdkwork/image-backend-sdk` | `npm install @sdkwork/image-backend-sdk` | `sdkwork-image-backend-sdk-typescript` | materialized |

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [image-backend-sdk-integration/SKILL.md](skills/image-backend-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))
- Generated language READMEs: `sdkwork-image-backend-sdk-typescript/generated/server-openapi/README.md`

### Regenerate And Verify

Run from the repository root:

```bash
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
