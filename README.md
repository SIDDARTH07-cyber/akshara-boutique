# Akshara Boutique — English UI working prototype

A boutique-style, responsive React + Vite application for an Indian ladies tailoring shop.

## Included working features
- Premium boutique dashboard with order, customer, payment and outstanding summaries.
- Customer book: add customers using a name alone (mobile number and notes are optional), search, open customer profile and view order history.
- Orders: create a single order with multiple garment/service line items.
- Each line item supports quantity, per-piece price, design notes and service-specific measurement fields.
- Measurement templates for blouse, chudidar, kurti, dress, lehenga, skirt, saree falls/pico, alterations, maggam and computer embroidery.
- Multiple advance/part payments per order, payment method and payment history.
- Automatic order total, paid amount and remaining balance calculations.
- Order status management and delivery reminder screen grouped by overdue/today/tomorrow/upcoming.
- Design gallery: upload multiple images, title them, categorize Maggam Work / Computer Work and remove designs.
- Simple calculator.
- Local browser persistence using localStorage.
- Responsive layout and basic PWA manifest/service worker.

## Run on Windows
1. Install Node.js LTS from https://nodejs.org/
2. Extract the ZIP.
3. Open the `Akshara_Boutique` folder in VS Code.
4. Open Terminal and run:

```bash
npm install
npm run dev
```

5. Open the URL Vite prints, usually `http://localhost:5173`.

Production build:

```bash
npm run build
npm run preview
```

## Customer entry
- Open **Customers** from the sidebar/menu and select **Add Customer**.
- Enter the customer name. Mobile number and notes are optional.
- Select **Save customer**. The new record appears in the customer list.

## Data storage and important limitations
This prototype saves changes in the browser's localStorage. This means data stays on that browser/device but is not synced to another phone or computer. Browser data can be lost if site data is cleared or the device is reset. Export/backup and cloud sync are not implemented yet. Uploaded gallery photos are stored as browser data URLs, so use a modest number of small images during prototype testing.

The reminder screen checks dates when the app is opened. It does not yet send push notifications while the app is closed. Reliable Android background notifications require a deployed HTTPS app, push subscription, server-side scheduler and notification service.

Do not use this prototype as the sole record system for real customer data until authentication, cloud database, secure backups and owner-only access policies are implemented.

## Database next step
`supabase/schema.sql` contains a starting PostgreSQL schema for customers, orders, multiple order items, measurements, payments, gallery, expenses and reminders. Run it in Supabase SQL Editor only after creating a project. Configure Supabase Auth, Row Level Security and private Storage policies before connecting it to the app.

## Suggested next production milestones
1. Cloud database integration and sign-in.
2. Measurement history versions and customer-specific garment templates.
3. Gallery storage in private cloud bucket and attach selected design to order.
4. Expense and profit reporting.
5. Scheduled push notifications and WhatsApp Business integration.
6. Export/restore and daily backup.
