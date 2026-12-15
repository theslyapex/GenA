# GenA Technical Architecture

## 1. System overview
- Android client: Flutter
- Web client: Next.js + TypeScript
- Backend platform: Supabase (PostgreSQL, Auth, Storage, Edge Functions)
- AI orchestration: provider-agnostic service boundary
- Payments: Iranian payment gateway, verified server-side
- Source control and delivery: GitHub

Both clients use the same backend contracts and authorization model.

## 2. Logical components
1. Identity: Supabase Auth and user profile.
2. Store domain: stores, store settings, brand identity.
3. Catalog: products, categories, attributes, product media.
4. Studio: templates, design documents, render/export jobs.
5. AI gateway: text generation, background removal, image generation/editing providers.
6. Billing: plans, subscriptions, credit ledger, payment orders.
7. Admin: operational tools, moderation, template publishing, audit events.

## 3. Initial database entities
- profiles
- stores
- store_members (reserved for future multi-user stores)
- product_categories
- products
- product_media
- templates
- template_versions
- design_projects
- generation_jobs
- generated_assets
- plans
- subscriptions
- credit_accounts
- credit_ledger
- payment_orders
- payment_events
- admin_audit_logs

Use UUID primary keys, created_at/updated_at timestamps, explicit ownership columns, and indexes for common owner/status/time queries.

## 4. Security
- Enable RLS on all user-owned tables.
- Users can access only their own profile, stores, products, media, projects, jobs, and billing records.
- Never expose service-role keys or AI provider secrets to clients.
- Verify payment callbacks on the server and reconcile with the gateway before granting credits.
- Credit changes are append-only ledger entries; never trust a client-supplied balance.
- Use signed, short-lived URLs for private media where appropriate.
- Record privileged admin actions in an audit log.

## 5. AI job lifecycle
1. Client requests an operation with product/template references.
2. Server validates ownership, plan entitlement, and estimated credit cost.
3. Server reserves or atomically debits credits according to the chosen ledger policy.
4. A generation job is created with an idempotency key.
5. Worker/provider adapter processes the job.
6. Output is stored in private object storage.
7. Job status and output metadata are updated.
8. On terminal failure, release/refund the reserved amount through a compensating ledger entry.

Do not hold a mobile or browser request open for long-running image operations.

## 6. Provider abstraction
Define stable internal interfaces for:
- Text generation
- Image generation/editing
- Background removal
- Image enhancement

Provider-specific request/response formats stay behind adapters. Store provider, model, cost estimate, latency, and outcome for each job.

## 7. Environments
- Local development
- Staging
- Production

Use separate Supabase projects or isolated environments. Keep migrations in version control and promote changes through reviewed migrations.

## 8. Observability
Track job success/failure, latency, provider errors, credit reconciliation, payment callback outcomes, and client crashes. Avoid logging secrets or unnecessary personal data.
