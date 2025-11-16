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
