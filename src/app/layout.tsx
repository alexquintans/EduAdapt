import type { Metadata } from 'next'
import { Inter } from 'next/font/google'
import './globals.css'

const inter = Inter({ subsets: ['latin'] })

export const metadata: Metadata = {
  title: 'EduAdapt - Educational Adaptation Platform',
  description: 'Personalized learning through adaptive technology and AI-driven content delivery',
  keywords: ['education', 'adaptive learning', 'personalized education', 'edtech'],
  authors: [{ name: 'Alex Quintans' }],
  openGraph: {
    title: 'EduAdapt - Educational Adaptation Platform',
    description: 'Personalized learning through adaptive technology and AI-driven content delivery',
    type: 'website',
  },
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en">
      <body className={inter.className}>
        <div className="min-h-screen bg-gray-50">
          {children}
        </div>
      </body>
    </html>
  )
}
