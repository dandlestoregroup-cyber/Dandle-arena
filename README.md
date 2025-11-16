# **DANDLE ARENA™**

A ruthlessly optimized, mobile-first sales gamification platform for luxury recliner sales, designed to transform Istikbal **Victory Champions** into unstoppable revenue machines through a neurologically optimized performance ecosystem.

**Brand DNA**: Quiet Luxury Meets Relentless Performance
**Mission**: Empower every representative with a seamless, gamified sales experience.
**Battle Cry**: "حيث يلتقي التميز بالأناقة" (Where Excellence Meets Elegance)
**Victory Promise**: "Comfort, Crafted for the Finest"

---

## Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Tech Stack](#tech-stack)
4. [Directory Structure](#directory-structure)
5. [Setup Instructions](#setup-instructions)
6. [Configuration](#configuration)
7. [API Integrations](#api-integrations)
8. [Gamification System](#gamification-system)
9. [Product Catalog](#product-catalog)
10. [Order Configurator](#order-configurator)
11. [Sales Mastery Quiz](#sales-mastery-quiz)
12. [Neurological Dominance Engine](#neurological-dominance-engine)
13. [Notifications and Automations](#notifications-and-automations)
14. [Admin Setup and User Management](#admin-setup-and-user-management)
15. [Onboarding and Support](#onboarding-and-support)
16. [Contributing](#contributing)
17. [License](#license)

---

## Overview

DANDLE ARENA™ is a mobile-first sales platform built for Istikbal's luxury recliner line. It combines a visually stunning, gamified interface with real-time performance tracking, a 90-second order configurator, and a comprehensive sales academy to drive conversions and foster a culture of excellence.

**Core Philosophy**:
- **Quiet Luxury**: Premium recliners that embody status, sanctuary, pride, and belonging.
- **Relentless Performance**: A dopamine-driven system to make high performance addictive.

**Color Palette**:
- Conquest Orange: `#F37A1D`
- Victory White: `#F8F5F0`
- Domination Black: `#2E2E2E`
- Legend Gold: `#A68A64`

**Typography**:
- Arabic: Cairo
- English: Playfair (Headings), Inter (Body)

---

## Features

### 1. Five-Tab Navigation
A mobile-first, RTL-supported interface with five core tabs:
| Icon | Tab Name | Arabic Name | Purpose |
|------|----------|-------------|---------|
| 🏛️ | MY ARENA | الأرينا | Performance dashboard with KPIs |
| ⚡ | STRIKE FORCE | إغلاق صفقة | 90-second order configurator |
| 📊 | COMMAND CENTER | متابعة الطلبات | Fulfillment Kanban board and action challenge logging |
| 🧠 | WAR ACADEMY | أكاديمية النصر | Sales training, quizzes, and integrated guidance |
| 👑 | HALL OF LEGENDS | ملفي الشخصي | Personal performance, leaderboards, onboarding, and support |

### 2. Gamified Sales System
- **Team Catalyst Formula**: `Final Score = Individual Points × Branch Performance %`
- Points for actions like closing deals (+200), featured stories (+75), and quiz performance (+50).
- Bonuses: Bronze (10 sales/month = 5,000 EGP), Silver (20 sales = 12,000 EGP), Annual Legend (50,000 EGP + Trophy).
- **Action Challenges**: Must be logged on the Command Center wall and approved by the manager to count towards points (+25).

### 3. Neurological Dominance Engine
- Dopamine triggers: Confetti animations, real-time commission updates, progress rings.
- Competitive urgency: Live leaderboards (refreshed every 60s), branch competitions.
- Social validation: Slack/WhatsApp announcements, monthly Hall of Fame.

### 4. 90-Second Order Configurator
A five-phase visual flow for rapid deal closure:
1. Product discovery with cinematic product cards.
2. Core configuration (base mechanism, power/manual).
3. Visual customization (color swatches).
4. Add-ons (cup holders, USB charging, side pockets).
5. Emotional close (gift wrapping marked as "Coming Soon", legacy plate upsells).

### 5. Sales Mastery Quiz
A 45-question gauntlet delivered over 5 days (9 questions/day) covering product knowledge, customer handling, objection resolution, system usage, and advanced product details.

### 6. Admin Setup and User Management
- Dedicated admin dashboard for adding **Victory Champions**, branch managers, and finance team members, with customizable usernames/full names and automated credential generation.
- Role-based access: Admin (full control), Manager (branch oversight), Victory Champion (sales actions), Finance (invoice viewing/approvals).

### 7. Onboarding and Support
- **Onboarding Slides/Tour**: A 5-step gamified tour for first-time users, accessible anytime via Hall of Legends.
- **Dandle Support**: WhatsApp support button and in-app error reporting form with screenshot upload.

---

## Tech Stack

- **Frontend**: Next.js 14 (App Router), Tailwind CSS, Framer Motion
- **Backend**: Supabase (Database, Authentication, Real-time)
- **Integrations**:
  - Shopify Admin API (Inventory)
  - WhatsApp Business API (Notifications and support)
  - Slack Webhooks (Approvals & Celebrations)
  - Aramex API (Shipping)
  - QuickBooks Online (Financial Sync)
  - SendGrid/Resend (Error reporting emails)
- **Security**: Supabase Row-Level Security (RLS), JWT Authentication
- **Performance**: Next.js Image Optimization, Edge Caching, Real-time Subscriptions

---

## Directory Structure

```plaintext
dandle-arena/
├── /app/                     # Next.js App Router
│   ├── /api/                 # API routes
│   │   ├── /users/           # User management endpoints
│   │   └── /support/         # Error reporting endpoints
│   ├── /arena/               # My Arena (Dashboard)
│   ├── /strike-force/        # Order Configurator
│   ├── /command-center/      # Fulfillment Hub
│   ├── /war-academy/         # Sales Academy
│   │   ├── page.tsx          # Accordion sections with integrated guidance
│   │   └── quiz.tsx          # 45-question quiz system
│   ├── /hall-of-legends/     # Profile, Leaderboards, Onboarding, Support
│   ├── /admin/               # Admin setup dashboard
│   └── /_components/         # Reusable UI components
├── /public/                  # Static assets (images, fonts, onboarding slides)
├── /styles/                  # Tailwind CSS configurations
├── /lib/                     # Utility functions and Supabase client
├── /scripts/                 # Setup and seeding scripts
│   ├── supabase-schema.sql   # Database schema
│   └── seed-data.js         # Seed data
├── /docs/                    # Documentation
│   └── quiz-questions.md     # 45 quiz questions
├── /tests/                   # Unit and integration tests
├── .env.example              # Environment variable template
├── next.config.js            # Next.js configuration
├── tailwind.config.js        # Tailwind configuration
├── package.json              # Dependencies and scripts
├── CODE_OF_CONDUCT.md        # Code of conduct
├── PULL_REQUEST_TEMPLATE.md  # PR template
├── LICENSE                   # MIT License
└── README.md                 # Project documentation
```

---

## Setup Instructions

### Prerequisites
- Node.js 18+
- Supabase account
- API keys for Shopify, WhatsApp, Slack, Aramex, QuickBooks, SendGrid/Resend

### Installation
1. **Clone the repository**:
   ```bash
   git clone https://github.com/dandlestoregroup-cyber/Dandle-arena.git
   cd Dandle-arena
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Set up environment variables**:
   Copy `.env.example` to `.env.local` and fill in the required keys:
   ```plaintext
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
   SHOPIFY_API_KEY=your_shopify_api_key
   WHATSAPP_API_TOKEN=your_whatsapp_token
   SLACK_WEBHOOK_URL=your_slack_webhook
   ARAMEX_API_KEY=your_aramex_key
   QUICKBOOKS_CLIENT_ID=your_quickbooks_id
   QUICKBOOKS_CLIENT_SECRET=your_quickbooks_secret
   ISTIKBAL_FINANCE_EMAIL=finance@istikbal.com
   SUPPORT_EMAIL=support@dandle.com
   SENDGRID_API_KEY=your_sendgrid_key
   DANDLE_WHATSAPP_NUMBER=+1234567890
   ```

4. **Set up Supabase**:
   - Create a new Supabase project.
   - Run the SQL scripts in `/scripts/supabase-schema.sql` to initialize the database.
   - Enable Row-Level Security (RLS) for tables.

5. **Seed sample data**:
   ```bash
   node scripts/seed-data.js
   ```

6. **Run the development server**:
   ```bash
   npm run dev
   ```

7. **Build and deploy**:
   ```bash
   npm run build
   npm run start
   ```

---

## Configuration

See the full configuration details in the repository files for Supabase schema, Tailwind configuration, and Next.js setup.

---

## API Integrations

| Integration | Purpose | Endpoint Usage |
|-------------|---------|----------------|
| Shopify Admin API | Inventory sync | Product and variant updates |
| WhatsApp Business API | Notifications and support | Order confirmations, updates, support inquiries |
| Slack Webhooks | Celebrations and approvals | Achievement broadcasts, manager approvals |
| Aramex API | Shipping | Order fulfillment tracking |
| QuickBooks Online | Financials | Sales, commission, and invoice sync |
| SendGrid/Resend | Error reporting | Sending emails with screenshots |

---

## Gamification System

### Team Catalyst Formula
`Final Score = Individual Points × Branch Performance %`

### Point Matrix
| Action | Points |
|--------|--------|
| Closing a Deal | +200 |
| Story Featured | +75 |
| 90%+ Quiz | +50 |
| Action Challenge (Approved) | +25 |
| Submit Story | +15 |
| Correct Quiz Answer | +5 |
| Daily Login | +2 |

- **Action Challenge Logging**: Challenges are logged on the Command Center wall. Managers review and approve via drag-and-drop or buttons, triggering points (+25) and notifications.

### Bonuses
- **Bronze Conquest**: 10 sales/month = 5,000 EGP
- **Silver Domination**: 20 sales/month = 12,000 EGP
- **Annual Legend**: Top performer = 50,000 EGP + Trophy

---

## Product Catalog

| Product | SKU | Pricing (EGP) | Key Features |
|---------|-----|---------------|--------------|
| **Dandle RelaxMax** | RLX | Manual: 26,499<br>Power: 34,969 | Zero-Gravity, Split-Back, Executive Statement |
| **Dandle Diva** | DIV | Manual: 28,919<br>Power: 37,389 | Razor-Sharp Design, Tactile Luxury, Brand Amplifier |
| **Dandle ComfortPlus** | CMP | Power Only: 44,649 | Therapeutic Precision, Micro-Adjustments, Plush Comfort |
| **Dandle CozyCompanion** | CZY | Loveseat: 53,900<br>Family Set: 70,400 | Connection Architecture, Integrated Intelligence, Durable Materials |

**Add-Ons**:
- Cup Holders: +450 EGP
- USB Charging: +750 EGP
- Side Pocket: +350 EGP
- Coronation Gift Wrapping: Coming Soon (+1,500 EGP)
- Legacy Plate: +3,000 EGP

**Color Palette**: Midnight Charcoal, Camel Leather, Forest Pine, Merlot, River Stone, Ink Blue, Oat Milk, Burnt Orange

---

## Contributing

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/your-feature`).
3. Commit changes (`git commit -m "Add your feature"`).
4. Push to the branch (`git push origin feature/your-feature`).
5. Open a Pull Request.

Please follow the [Code of Conduct](CODE_OF_CONDUCT.md) and use the [Pull Request Template](PULL_REQUEST_TEMPLATE.md).

---

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.