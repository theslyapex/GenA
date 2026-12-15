# GenA Delivery Roadmap

## Phase 0 — Foundation
- [x] Confirm product name: GenA / Generation Alpha
- [x] Confirm repository: theslyapex/GenA
- [x] Establish product specification
- [x] Establish initial technical architecture
- [ ] Create application workspace structure
- [ ] Configure linting, formatting, and CI

## Phase 1 — Backend foundation
- [ ] Create Supabase environments
- [ ] Add database migrations
- [ ] Implement authentication and profiles
- [ ] Implement stores and product catalog
- [ ] Configure Storage buckets and RLS
- [ ] Add seed data and development fixtures

## Phase 2 — Client foundations
- [ ] Flutter app shell, navigation, RTL and Estedad
- [ ] Next.js web shell, responsive navigation and RTL
- [ ] Shared design tokens and component conventions
- [ ] Authentication flows on both clients

## Phase 3 — Catalog and media
- [ ] Store profile and brand settings
- [ ] Product CRUD and category-neutral attributes
- [ ] Multi-image upload and media library
- [ ] Product search, filtering, and pagination

## Phase 4 — Content studio
- [ ] Template schema and versioning
- [ ] Deterministic template renderer
- [ ] Poster and story editor
- [ ] Background removal provider adapter
- [ ] Persian caption and description generation
- [ ] Async job status, retries, and output history

## Phase 5 — Monetization and operations
- [ ] Plans and entitlements
- [ ] Append-only credit ledger
- [ ] Payment order and verified callback flow
- [ ] Subscription lifecycle
- [ ] Admin workspace and audit trail

## Phase 6 — Release readiness
- [ ] Security and RLS review
- [ ] Payment and credit reconciliation tests
- [ ] AI cost and failure-path tests
- [ ] Device and responsive UI testing
- [ ] Pilot with real merchants
- [ ] Fix pilot feedback and prepare first release

## Release gate
Do not launch paid AI generation until cost limits, idempotency, payment verification, credit reconciliation, and failure refunds have been tested end-to-end.
