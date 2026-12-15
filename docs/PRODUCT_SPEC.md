# GenA Product Specification
**Brand:** GenA  
**Full name:** Generation Alpha  
**Product:** GenA Studio  
**Category:** AI-powered commerce content creation  
**Platforms:** Android + Web

## 1. Product promise
Help any online merchant create consistent, attractive, conversion-oriented product content from one reusable product record.

## 2. Target customers
General online merchants, including fashion, beauty, electronics, home goods, food, jewelry, crafts, and social-commerce sellers. The product model remains category-neutral; templates and optional attributes can be category-specific.

## 3. Core user journey
1. Create an account and store profile.
2. Add a product with title, price, description, attributes, and photos.
3. Choose an output: product image, poster, story, caption, or product description.
4. Select a template and customize text, colors, and layout.
5. Generate or render the asset.
6. Preview, revise, export, and share.
7. View generation history and remaining credits.

## 4. MVP capabilities
### Account and store
- Email-based sign-up/sign-in and profile
- One store per account initially, with schema support for multiple stores later
- Store logo, brand colors, contact and social details

### Product catalog
- Create, edit, archive, and delete products
- Product title, category, price, compare-at price, short and long description
- SKU optional; product attributes stored flexibly
- Multiple images per product
- Search, filters, and pagination

### Content studio
- Background removal for uploaded product photos
- Template-based poster and story composition
- Editable text, price, discount, badge, colors, and logo
- Persian caption and product-description generation
- Preview and export to PNG/JPEG
- Generation history and retry

### Monetization
- Free allowance with strict usage caps
- Monthly and annual subscription plans
- Paid credit top-ups
- Server-authoritative credit ledger
- Transaction and subscription history

### Administration
- User and store lookup
- Product and generated-asset moderation/support views
- Template management and activation
- AI job monitoring and retry
- Credit adjustments with audit trail
- Payment and subscription reconciliation

## 5. Explicitly out of MVP
- AI video generation
- Full e-commerce storefront builder
- Direct publishing integrations with social platforms
- Team seats and complex staff permissions
- Marketplace for user-created templates
- Automated ad campaign management

## 6. Product quality requirements
- Persian-first RTL interface and Estedad typography
- Responsive web panel and Android layouts
- Clear generation progress and recoverable failures
- Private user media by default
- Per-user authorization enforced in the database
- Accessible export sizes and predictable image quality
- Transparent credit cost before paid generation

## 7. Business metrics
Activation: first product created and first asset exported.  
Engagement: active stores, products, and exports per week.  
Monetization: free-to-paid conversion, paid generation rate, subscription renewal.  
Unit economics: AI cost per successful output, gross margin per plan, refund/failure rate.
