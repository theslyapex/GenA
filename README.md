# GenA
### Generation Alpha

GenA is an AI-powered content creation workspace for online stores. It helps merchants turn product information and photos into polished, ready-to-publish marketing assets.

## Product
- Android application built with Flutter
- Web workspace built with Next.js and TypeScript
- Shared backend powered by Supabase
- Modular AI services for text generation and image processing
- Credit wallet, subscriptions, and payment integration

## Initial target market
Online stores across product categories. The platform uses a category-neutral product model with category-specific templates and workflows.

## MVP
1. Authentication and user profiles
2. Store and product management
3. Product image uploads and media library
4. Background removal
5. Template-based promotional posters and stories
6. Persian product descriptions and captions
7. Export and sharing
8. Credit ledger, purchases, and subscriptions
9. Admin workspace for users, templates, jobs, and transactions

## Repository structure
```
apps/
  mobile/       # Flutter Android app
  web/          # Next.js web app
services/
  supabase/     # SQL migrations, policies, edge functions
  ai-engine/    # Provider-agnostic AI orchestration
docs/           # Product, architecture, and delivery documentation
```

## Principles
- Persian-first, RTL-ready user experience
- Secure server-side payment verification and credit accounting
- Provider-agnostic AI integrations
- Async processing for expensive image-generation tasks
- Small, measurable MVP before expanding scope

## Status
Project foundation and product specifications are being established. No production integrations or releases are implied by this repository yet.
