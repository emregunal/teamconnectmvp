import React from 'react'
import MobileMenu from './MobileMenu.jsx'
import { useI18n } from '../i18n.jsx'

export default function Navbar() {
  const [open, setOpen] = React.useState(false)
  const { t, lang, toggle } = useI18n()
  return (
    <header className="sticky top-0 z-40 bg-[#262739] text-white border-b border-[#f2632f]/30">
      <div className="container-pad h-14 grid grid-cols-3 items-center">
        {/* Left: Brand */}
        <div className="flex items-center">
          <a href="#" className="flex items-baseline gap-1 select-none">
            <span className="font-extrabold tracking-wide text-[#f2632f]">TEAM</span>
            <span className="font-extrabold tracking-wide">CHAT</span>
          </a>
        </div>

        {/* Center: Home button */}
        <div className="hidden md:flex items-center justify-center">
          <a
            href="#"
            className="inline-flex items-center gap-2 rounded-md bg-[#f2632f] text-white px-3 py-1.5 text-sm shadow-sm hover:opacity-95 transition"
          >
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="opacity-90">
              <path d="M3 10.5L12 3l9 7.5" />
              <path d="M5 10v10h5v-6h4v6h5V10" />
            </svg>
            <span>{t('nav.home')}</span>
          </a>
        </div>

        {/* Right: Language + Login */}
        <div className="hidden md:flex items-center justify-end gap-4">
          <button onClick={toggle} className="flex items-center gap-2 text-sm text-white/90 hover:text-white">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="opacity-90">
              <circle cx="12" cy="12" r="10" />
              <path d="M2 12h20M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z" />
            </svg>
            <span>{t('nav.lang')}</span>
          </button>
          <a href="#cta" className="inline-flex items-center rounded-md bg-[#f2632f] text-white px-3 py-1.5 text-sm shadow-sm hover:opacity-95 transition">{t('nav.signIn')}</a>
        </div>

        {/* Mobile hamburger */}
        <div className="md:hidden col-span-2 col-start-3 flex items-center justify-end">
          <button
            onClick={() => setOpen(true)}
            aria-label="Menüyü aç"
            className="inline-flex items-center justify-center h-10 w-10 rounded-md border border-white/20 bg-white/5"
          >
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <line x1="3" y1="6" x2="21" y2="6"></line>
              <line x1="3" y1="12" x2="21" y2="12"></line>
              <line x1="3" y1="18" x2="21" y2="18"></line>
            </svg>
          </button>
        </div>
      </div>
      <MobileMenu open={open} onClose={() => setOpen(false)} lang={lang} onToggleLang={toggle} />
    </header>
  )
}
