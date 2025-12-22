import React from 'react'
import { useI18n } from '../i18n.jsx'

export default function MobileMenu({ open, onClose, onToggleLang }) {
  const { t } = useI18n()
  if (!open) return null
  return (
    <div className="fixed inset-0 z-50">
      <div className="absolute inset-0 bg-black/50" onClick={onClose} />
      <aside className="absolute inset-y-0 right-0 w-[90%] max-w-sm bg-[#1e2130] text-white shadow-2xl ring-1 ring-black/30 overflow-y-auto">
        {/* Header */}
        <div className="flex items-center justify-between px-5 py-4 border-b border-white/10">
          <a href="#" className="flex items-baseline gap-1 select-none">
            <span className="font-extrabold tracking-wide text-[#f2632f]">TEAM</span>
            <span className="font-extrabold tracking-wide">CHAT</span>
          </a>
          <button onClick={onClose} aria-label="Menüyü kapat" className="p-2 rounded-md hover:bg-white/10">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <line x1="18" y1="6" x2="6" y2="18" />
              <line x1="6" y1="6" x2="18" y2="18" />
            </svg>
          </button>
        </div>

        {/* Featured card */}
        <div className="px-4 py-4">
          <div className="rounded-xl bg-[#ff6a33] text-white p-4 shadow flex items-start gap-3">
            <div className="mt-0.5 h-8 w-8 rounded-lg bg-white/20 flex items-center justify-center">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="opacity-90">
                <path d="M3 10.5L12 3l9 7.5" />
                <path d="M5 10v10h5v-6h4v6h5V10" />
              </svg>
            </div>
            <div className="flex-1">
              <div className="font-semibold">{t('nav.home')}</div>
              <div className="text-sm text-white/90">Uygulamanın ana sayfası ve özellikler</div>
            </div>
            <div className="mt-1 h-2 w-2 rounded-full bg-white" />
          </div>
        </div>

        {/* Help & Support */}
        <div className="px-4 pt-2 pb-6">
          <div className="px-1 py-2 text-xs uppercase tracking-wider text-white/60">{t('help.title')}</div>
          <div className="space-y-3">
            {[
              { title: t('help.faq'), desc: t('help.faq.d') },
              { title: t('help.guide'), desc: t('help.guide.d') },
              { title: t('help.contact'), desc: t('help.contact.d') },
              { title: t('help.switch'), desc: '' , action: 'toggle' },
            ].map((i) => (
              <button key={i.title} onClick={i.action==='toggle'? onToggleLang: undefined} className="w-full text-left flex items-start gap-3 rounded-lg border border-white/10 bg-white/5 p-3">
                <div className="h-8 w-8 rounded-full bg-white/10 flex items-center justify-center">
                  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                    <circle cx="12" cy="12" r="10" />
                  </svg>
                </div>
                <div className="flex-1">
                  <div className="text-sm font-semibold">{i.title}</div>
                  {i.desc ? <div className="text-xs text-white/70">{i.desc}</div> : null}
                </div>
              </button>
            ))}
          </div>
        </div>

        {/* Bottom actions */}
        <div className="px-4 pb-6">
          <div className="rounded-xl border border-white/10 bg-white/5 p-4 text-sm text-white/80">
            <div className="font-semibold text-white mb-1">Takım arkadaşlarınla bağlan!</div>
            Giriş yaparak tüm özelliklere erişim sağla
          </div>
          <a href="#cta" className="mt-3 inline-flex w-full items-center justify-center rounded-md bg-[#ff6a33] text-white px-4 py-3 text-sm font-semibold shadow-sm hover:opacity-95">
            🚀 Hemen Başla
          </a>
        </div>
      </aside>
    </div>
  )
}
