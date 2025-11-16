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
