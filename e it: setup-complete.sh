#!/bin/bash

# ============================================
# DANDLE ARENA™ - Complete Repository Setup
# One file to rule them all!
# ============================================

echo "🎮 DANDLE ARENA™ - COMPLETE SETUP STARTING..."
echo "================================================"

# Create all directories
echo "📁 Creating directory structure..."
mkdir -p app/{arena,strike-force,command-center,war-academy,hall-of-legends,admin}
mkdir -p app/api/{users,orders,support,action-challenges}
mkdir -p app/_components
mkdir -p scripts
mkdir -p docs
mkdir -p public
mkdir -p lib
mkdir -p types
mkdir -p hooks
mkdir -p utils

# ============================================
# DOWNLOAD FROM GISTS
# ============================================
echo "📥 Downloading README and Database Schema from Gists..."

# Download README
curl -sL https://gist.githubusercontent.com/dandlestoregroup-cyber/7e61f0345ce989ae7d781a855705fb64/raw -o README.md

# Download Database Schema
curl -sL https://gist.githubusercontent.com/dandlestoregroup-cyber/30528c47b4a7200604fd158b01b93163/raw -o scripts/supabase-schema.sql

# ============================================
# CREATE PACKAGE.JSON
# ============================================
echo "📦 Creating package.json..."
cat > package.json << 'ENDFILE'
{
  "name": "dandle-arena",
  "version": "1.0.0",
  "description": "DANDLE ARENA™ - Sales Gamification Platform",
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "seed": "node scripts/seed-data.js"
  },
  "dependencies": {
    "next": "14.0.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "@supabase/supabase-js": "^2.38.0",
    "framer-motion": "^10.16.0",
    "@heroicons/react": "^2.0.18",
    "@sendgrid/mail": "^7.7.0",
    "tailwindcss": "^3.3.0",
    "axios": "^1.6.0",
    "date-fns": "^2.30.0",
    "recharts": "^2.10.0",
    "react-hot-toast": "^2.4.1",
    "zustand": "^4.4.7",
    "react-hook-form": "^7.48.0",
    "@tanstack/react-query": "^5.12.0"
  },
  "devDependencies": {
    "@types/node": "^20",
    "@types/react": "^18",
    "@types/react-dom": "^18",
    "autoprefixer": "^10.0.1",
    "eslint": "^8",
    "eslint-config-next": "14.0.0",
    "postcss": "^8",
    "typescript": "^5",
    "prettier": "^3.1.0",
    "@typescript-eslint/parser": "^6.13.0",
    "@typescript-eslint/eslint-plugin": "^6.13.0"
  }
}
ENDFILE

# ============================================
# CREATE TAILWIND CONFIG
# ============================================
echo "🎨 Creating tailwind.config.js..."
cat > tailwind.config.js << 'ENDFILE'
module.exports = {
  content: [
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
    "./pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}"
  ],
  theme: {
    extend: {
      colors: {
        conquestOrange: "#F37A1D",
        victoryWhite: "#F8F5F0",
        dominationBlack: "#2E2E2E",
        legendGold: "#A68A64"
      },
      fontFamily: {
        cairo: ["Cairo", "sans-serif"],
        playfair: ["Playfair Display", "serif"],
        inter: ["Inter", "sans-serif"]
      },
      animation: {
        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'slide-up': 'slideUp 0.5s ease-out',
        'fade-in': 'fadeIn 0.3s ease-in',
        'spin-slow': 'spin 3s linear infinite'
      },
      keyframes: {
        slideUp: {
          '0%': { transform: 'translateY(20px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' }
        },
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' }
        }
      }
    }
  },
  plugins: []
}
ENDFILE

# ============================================
# CREATE NEXT.CONFIG.JS
# ============================================
echo "⚙️ Creating next.config.js..."
cat > next.config.js << 'ENDFILE'
module.exports = {
  images: {
    domains: ["supabase.co", "cdn.shopify.com", "images.unsplash.com"],
  },
  i18n: {
    locales: ["en", "ar"],
    defaultLocale: "en",
    localeDetection: false
  },
  experimental: {
    serverActions: true
  },
  env: {
    NEXT_PUBLIC_APP_VERSION: "1.0.0",
    NEXT_PUBLIC_APP_NAME: "DANDLE ARENA"
  }
}
ENDFILE

# ============================================
# CREATE TYPESCRIPT CONFIG
# ============================================
echo "📘 Creating tsconfig.json..."
cat > tsconfig.json << 'ENDFILE'
{
  "compilerOptions": {
    "target": "es5",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": true,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [
      {
        "name": "next"
      }
    ],
    "paths": {
      "@/*": ["./*"],
      "@/components/*": ["./app/_components/*"],
      "@/lib/*": ["./lib/*"],
      "@/hooks/*": ["./hooks/*"],
      "@/utils/*": ["./utils/*"],
      "@/types/*": ["./types/*"]
    }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
ENDFILE

# ============================================
# CREATE POSTCSS CONFIG
# ============================================
echo "🎯 Creating postcss.config.js..."
cat > postcss.config.js << 'ENDFILE'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
ENDFILE

# ============================================
# CREATE ENV EXAMPLE
# ============================================
echo "🔐 Creating .env.example..."
cat > .env.example << 'ENDFILE'
# Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key

# Shopify Configuration  
SHOPIFY_API_KEY=your_shopify_api_key
SHOPIFY_API_SECRET=your_shopify_secret
SHOPIFY_STORE_DOMAIN=your-store.myshopify.com
SHOPIFY_ACCESS_TOKEN=your_shopify_access_token
SHOPIFY_WEBHOOK_SECRET=your_webhook_secret

# WhatsApp Business API
WHATSAPP_API_TOKEN=your_whatsapp_business_api_token
DANDLE_WHATSAPP_NUMBER=+201234567890
WHATSAPP_WEBHOOK_VERIFY_TOKEN=your_verify_token

# Slack Integration
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/WEBHOOK/URL
SLACK_BOT_TOKEN=xoxb-your-token
SLACK_SIGNING_SECRET=your_signing_secret

# Aramex Shipping
ARAMEX_API_KEY=your_aramex_api_key
ARAMEX_ACCOUNT_NUMBER=your_aramex_account
ARAMEX_USERNAME=your_aramex_username
ARAMEX_PASSWORD=your_aramex_password

# QuickBooks Integration
QUICKBOOKS_CLIENT_ID=your_quickbooks_client_id
QUICKBOOKS_CLIENT_SECRET=your_quickbooks_client_secret
QUICKBOOKS_REDIRECT_URI=http://localhost:3000/api/quickbooks/callback
QUICKBOOKS_ENVIRONMENT=sandbox

# Email Configuration
ISTIKBAL_FINANCE_EMAIL=finance@istikbal.com
SUPPORT_EMAIL=support@dandle.com
SENDGRID_API_KEY=your_sendgrid_api_key
FROM_EMAIL=noreply@dandle.com

# App Configuration
NEXT_PUBLIC_APP_URL=http://localhost:3000
JWT_SECRET=your_jwt_secret_key
ENDFILE

# ============================================
# CREATE GITIGNORE
# ============================================
echo "🚫 Creating .gitignore..."
cat > .gitignore << 'ENDFILE'
# dependencies
/node_modules
/.pnp
.pnp.js
.yarn/install-state.gz

# testing
/coverage

# next.js
/.next/
/out/

# production
/build

# misc
.DS_Store
*.pem

# debug
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# local env files
.env*.local
.env

# vercel
.vercel

# typescript
*.tsbuildinfo
next-env.d.ts

# IDE
.idea
.vscode
*.swp
*.swo

# OS
Thumbs.db
ENDFILE

# ============================================
# CREATE APP LAYOUT
# ============================================
echo "📱 Creating app/layout.tsx..."
cat > app/layout.tsx << 'ENDFILE'
import './globals.css'
import type { Metadata } from 'next'
import { Cairo, Playfair_Display, Inter } from 'next/font/google'

const cairo = Cairo({ 
  subsets: ['latin', 'arabic'], 
  variable: '--font-cairo',
  display: 'swap'
})

const playfair = Playfair_Display({ 
  subsets: ['latin'], 
  variable: '--font-playfair',
  display: 'swap'
})

const inter = Inter({ 
  subsets: ['latin'], 
  variable: '--font-inter',
  display: 'swap'
})

export const metadata: Metadata = {
  title: 'DANDLE ARENA™ | Sales Gamification Platform',
  description: 'Transform your sales force into Victory Champions with the ultimate gamification platform',
  keywords: 'sales, gamification, dandle, arena, victory champions',
  authors: [{ name: 'DANDLE Store Group' }],
  viewport: 'width=device-width, initial-scale=1',
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en" className={`${cairo.variable} ${playfair.variable} ${inter.variable}`}>
      <body className="font-cairo bg-victoryWhite text-dominationBlack antialiased">
        {children}
      </body>
    </html>
  )
}
ENDFILE

# ============================================
# CREATE GLOBALS CSS
# ============================================
echo "🎨 Creating app/globals.css..."
cat > app/globals.css << 'ENDFILE'
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  :root {
    --conquest-orange: #F37A1D;
    --victory-white: #F8F5F0;
    --domination-black: #2E2E2E;
    --legend-gold: #A68A64;
  }

  * {
    @apply border-border;
  }

  body {
    @apply bg-victoryWhite text-dominationBlack;
  }
}

@layer components {
  .arena-gradient {
    @apply bg-gradient-to-r from-conquestOrange to-legendGold;
  }
  
  .victory-button {
    @apply px-6 py-3 bg-conquestOrange text-victoryWhite font-bold rounded-lg hover:bg-opacity-90 transition-all duration-300 shadow-lg hover:shadow-xl transform hover:-translate-y-0.5;
  }
  
  .champion-card {
    @apply bg-white rounded-xl shadow-lg p-6 border border-legendGold/20 hover:shadow-xl transition-all duration-300 hover:-translate-y-1;
  }

  .glass-effect {
    @apply bg-white/70 backdrop-blur-lg border border-white/20;
  }

  .text-gradient {
    @apply bg-clip-text text-transparent arena-gradient;
  }
}

@layer utilities {
  .animation-delay-200 {
    animation-delay: 200ms;
  }
  
  .animation-delay-400 {
    animation-delay: 400ms;
  }
}
ENDFILE

# ============================================
# CREATE MAIN PAGE
# ============================================
echo "🏠 Creating app/page.tsx..."
cat > app/page.tsx << 'ENDFILE'
'use client'

import { useState } from 'react'
import Link from 'next/link'

export default function Home() {
  const [hoveredCard, setHoveredCard] = useState<string | null>(null)

  const arenaModules = [
    {
      id: 'arena',
      title: '🏆 Arena',
      description: 'Your battlefield for glory and conquest',
      link: '/arena',
      color: 'from-orange-500 to-red-500'
    },
    {
      id: 'strike-force',
      title: '⚔️ Strike Force',
      description: 'Real-time sales operations command center',
      link: '/strike-force',
      color: 'from-blue-500 to-purple-500'
    },
    {
      id: 'command-center',
      title: '🎯 Command Center',
      description: 'Strategic oversight and battle planning',
      link: '/command-center',
      color: 'from-green-500 to-teal-500'
    },
    {
      id: 'war-academy',
      title: '📚 War Academy',
      description: 'Master the arts of conquest',
      link: '/war-academy',
      color: 'from-purple-500 to-pink-500'
    },
    {
      id: 'hall-of-legends',
      title: '🏛️ Hall of Legends',
      description: 'Where champions become immortal',
      link: '/hall-of-legends',
      color: 'from-yellow-500 to-orange-500'
    },
    {
      id: 'admin',
      title: '⚙️ Admin Fortress',
      description: 'System control and configuration',
      link: '/admin',
      color: 'from-gray-600 to-gray-800'
    }
  ]

  return (
    <main className="min-h-screen bg-gradient-to-br from-victoryWhite via-white to-orange-50">
      <div className="container mx-auto px-4 py-16">
        {/* Header */}
        <header className="text-center mb-16 animate-fade-in">
          <h1 className="text-7xl font-playfair text-conquestOrange mb-4 drop-shadow-lg">
            DANDLE ARENA™
          </h1>
          <p className="text-3xl text-dominationBlack/80 font-cairo">
            WHERE VICTORY CHAMPIONS ARE FORGED
          </p>
          <div className="mt-8 flex justify-center gap-8">
            <div className="text-center">
              <p className="text-4xl font-bold text-conquestOrange">0</p>
              <p className="text-sm text-dominationBlack/60">Active Champions</p>
            </div>
            <div className="text-center">
              <p className="text-4xl font-bold text-legendGold">0</p>
              <p className="text-sm text-dominationBlack/60">Total Points</p>
            </div>
            <div className="text-center">
              <p className="text-4xl font-bold text-green-500">0</p>
              <p className="text-sm text-dominationBlack/60">Deals Closed</p>
            </div>
          </div>
        </header>
        
        {/* Module Cards */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8 mt-16">
          {arenaModules.map((module, index) => (
            <Link href={module.link} key={module.id}>
              <div 
                className="champion-card cursor-pointer relative overflow-hidden group"
                style={{ animationDelay: `${index * 100}ms` }}
                onMouseEnter={() => setHoveredCard(module.id)}
                onMouseLeave={() => setHoveredCard(null)}
              >
                <div className={`absolute inset-0 bg-gradient-to-br ${module.color} opacity-0 group-hover:opacity-10 transition-opacity duration-300`} />
                <h2 className="text-2xl font-bold text-conquestOrange mb-4 group-hover:scale-105 transition-transform">
                  {module.title}
                </h2>
                <p className="text-dominationBlack/70">
                  {module.description}
                </p>
                <div className="mt-4 text-conquestOrange font-bold opacity-0 group-hover:opacity-100 transition-opacity">
                  Enter →
                </div>
              </div>
            </Link>
          ))}
        </div>
        
        {/* CTA Section */}
        <div className="text-center mt-20">
          <div className="glass-effect rounded-2xl p-12 max-w-2xl mx-auto">
            <h2 className="text-3xl font-playfair text-dominationBlack mb-6">
              Ready to Conquer?
            </h2>
            <p className="text-lg text-dominationBlack/70 mb-8">
              Join the ranks of Victory Champions and transform your sales journey into an epic conquest.
            </p>
            <button className="victory-button text-xl px-10 py-4">
              ENTER THE ARENA
            </button>
          </div>
        </div>

        {/* Footer */}
        <footer className="mt-20 text-center text-dominationBlack/50 text-sm">
          <p>© 2024 DANDLE ARENA™ - Forging Victory Champions</p>
          <p className="mt-2">Commission: Victory Champions 3.5% | Managers 1.5%</p>
        </footer>
      </div>
    </main>
  )
}
ENDFILE

# ============================================
# CREATE ROUTE PAGES
# ============================================
echo "📄 Creating route pages..."

# Arena page
cat > app/arena/page.tsx << 'ENDFILE'
export default function ArenaPage() {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-4xl font-playfair text-conquestOrange">The Arena</h1>
      <p className="mt-4 text-dominationBlack/70">Your battlefield awaits...</p>
    </div>
  )
}
ENDFILE

# Strike Force page
cat > app/strike-force/page.tsx << 'ENDFILE'
export default function StrikeForcePage() {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-4xl font-playfair text-conquestOrange">Strike Force</h1>
      <p className="mt-4 text-dominationBlack/70">Command your sales operations...</p>
    </div>
  )
}
ENDFILE

# Command Center page
cat > app/command-center/page.tsx << 'ENDFILE'
export default function CommandCenterPage() {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-4xl font-playfair text-conquestOrange">Command Center</h1>
      <p className="mt-4 text-dominationBlack/70">Strategic overview and control...</p>
    </div>
  )
}
ENDFILE

# War Academy page
cat > app/war-academy/page.tsx << 'ENDFILE'
export default function WarAcademyPage() {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-4xl font-playfair text-conquestOrange">War Academy</h1>
      <p className="mt-4 text-dominationBlack/70">Master the arts of sales conquest...</p>
    </div>
  )
}
ENDFILE

# Hall of Legends page
cat > app/hall-of-legends/page.tsx << 'ENDFILE'
export default function HallOfLegendsPage() {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-4xl font-playfair text-conquestOrange">Hall of Legends</h1>
      <p className="mt-4 text-dominationBlack/70">Where champions are immortalized...</p>
    </div>
  )
}
ENDFILE

# Admin page
cat > app/admin/page.tsx << 'ENDFILE'
export default function AdminPage() {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-4xl font-playfair text-conquestOrange">Admin Fortress</h1>
      <p className="mt-4 text-dominationBlack/70">System control panel...</p>
    </div>
  )
}
ENDFILE

# ============================================
# CREATE API ROUTES
# ============================================
echo "🔌 Creating API routes..."

# Users API
cat > app/api/users/route.ts << 'ENDFILE'
import { NextResponse } from 'next/server'

export async function GET() {
  return NextResponse.json({ 
    users: [],
    message: 'Users API endpoint ready'
  })
}

export async function POST(request: Request) {
  const body = await request.json()
  return NextResponse.json({ 
    success: true,
    data: body 
  })
}
ENDFILE

# Orders API
cat > app/api/orders/route.ts << 'ENDFILE'
import { NextResponse } from 'next/server'

export async function GET() {
  return NextResponse.json({ 
    orders: [],
    message: 'Orders API endpoint ready'
  })
}

export async function POST(request: Request) {
  const body = await request.json()
  return NextResponse.json({ 
    success: true,
    data: body 
  })
}
ENDFILE

# Support API
cat > app/api/support/route.ts << 'ENDFILE'
import { NextResponse } from 'next/server'

export async function POST(request: Request) {
  const body = await request.json()
  return NextResponse.json({ 
    success: true,
    message: 'Support request received',
    data: body 
  })
}
ENDFILE

# Action Challenges API
cat > app/api/action-challenges/route.ts << 'ENDFILE'
import { NextResponse } from 'next/server'

export async function GET() {
  return NextResponse.json({ 
    challenges: [],
    message: 'Action Challenges API endpoint ready'
  })
}
ENDFILE

# ============================================
# CREATE LICENSE
# ============================================
echo "📜 Creating LICENSE..."
cat > LICENSE << 'ENDFILE'
MIT License

Copyright (c) 2024 DANDLE ARENA™

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
ENDFILE

# ============================================
# CREATE SETUP DOCUMENTATION
# ============================================
echo "📚 Creating SETUP.md..."
cat > SETUP.md << 'ENDFILE'
# DANDLE ARENA™ Setup Instructions

## 🚀 Quick Start

### 1. Install Dependencies
```bash
npm install
