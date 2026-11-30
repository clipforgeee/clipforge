import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'ClipForge — Barber Video Studio', description: 'Turn your haircut footage into social-ready content.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
