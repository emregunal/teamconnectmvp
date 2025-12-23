import React from 'react'
import { useI18n } from '../i18n.jsx'

export default function SectionFour() {
  const { t } = useI18n()
  return (
    <section id="cta" className="relative overflow-hidden">
      {/* dark bg */}
      <div aria-hidden className="absolute inset-0 bg-[#141627]" />
      {/* soft circles */}
      <div aria-hidden className="pointer-events-none absolute -left-10 top-10 h-40 w-40 rounded-full bg-white/5" />
      <div aria-hidden className="pointer-events-none absolute right-10 top-16 h-40 w-40 rounded-full bg-white/5" />
      <div aria-hidden className="pointer-events-none absolute right-20 bottom-10 h-36 w-36 rounded-full bg-white/4" />

      <div className="container-pad relative py-24 md:py-36 text-center text-white">
        <div className="inline-flex items-center gap-2 rounded-full bg-white/10 px-4 py-2 text-xs md:text-sm">
          <span className="h-2 w-2 rounded-full bg-[#ff6a33]" /> {t('s4.badge')}
        </div>
        <h2 className="mt-6 text-3xl md:text-6xl font-extrabold leading-[1.1] tracking-tight">
          {t('s4.h1.l1')}
          <span className="block text-[#ff6a33]">{t('s4.h1.hl')}</span>
        </h2>
        <p className="mt-4 max-w-3xl mx-auto text-slate-200">{t('s4.p')}</p>

        <div className="mt-8">
          <a href="#cta" className="inline-flex items-center rounded-md bg-[#ff6a33] text-white px-6 py-3 text-sm md:text-base font-semibold shadow-sm hover:opacity-95">
            <span className="mr-2">🚀</span> {t('s4.cta')}
          </a>
          <div className="mt-3 text-xs text-white/70">{t('s4.sub')}</div>
        </div>

        <div className="mt-10 md:mt-14 grid grid-cols-3 gap-6 max-w-xl mx-auto">
          <div>
            <div className="text-2xl md:text-3xl font-extrabold text-[#ff6a33]">12+</div>
            <div className="text-white/80 text-sm">{t('stats.teams')}</div>
          </div>
          <div>
            <div className="text-2xl md:text-3xl font-extrabold text-[#ff6a33]">45+</div>
            <div className="text-white/80 text-sm">{t('stats.athletes')}</div>
          </div>
          <div>
            <div className="text-2xl md:text-3xl font-extrabold text-[#ff6a33]">250+</div>
            <div className="text-white/80 text-sm">{t('s4.stats.msg')}</div>
          </div>
        </div>
      </div>
    </section>
  )
}
