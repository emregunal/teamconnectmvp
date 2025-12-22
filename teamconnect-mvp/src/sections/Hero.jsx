import React from 'react'
import { useI18n } from '../i18n.jsx'

export default function Hero() {
  const { t } = useI18n()
  return (
    <section className="relative overflow-hidden min-h-[85vh] flex items-center">
      {/* background gradient matching hero.png */}
      <div aria-hidden className="absolute inset-0 bg-gradient-to-br from-[#1c2a3b] via-[#152437] to-[#0e2433]" />

      {/* floating accents */}
      <div aria-hidden className="absolute right-8 top-10 h-10 w-10 rounded-full bg-[#ff6a33] shadow-xl flex items-center justify-center">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M21 15a4 4 0 0 1-4 4H7l-4 4V7a4 4 0 0 1 4-4h10a4 4 0 0 1 4 4z"/></svg>
      </div>

      <div className="container-pad relative pt-16 md:pt-24 pb-24 md:pb-36">
        <div className="grid md:grid-cols-2 gap-12 items-start">
          {/* Left copy */}
          <div className="text-white">
            <div className="inline-flex items-center gap-2 rounded-full bg-white/10 border border-white/15 px-3 py-1 text-[12px] md:text-xs">
              <span className="h-2 w-2 rounded-full bg-[#ff6a33]" />
              {t('hero.badge')}
            </div>
            <h1 className="mt-4 text-4xl md:text-6xl font-extrabold leading-tight tracking-tight">
              <span className="block">{t('hero.h1.l1')}</span>
              <span className="block text-[#ff6a33]">{t('hero.h1.hl')}</span>
              <span className="block">{t('hero.h1.l3')}</span>
            </h1>
            <p className="mt-5 text-slate-200 max-w-xl text-sm md:text-base">{t('hero.p')}</p>
            <div className="mt-6 flex items-center gap-3">
              <a href="#cta" className="inline-flex items-center rounded-md bg-[#ff6a33] text-white px-4 py-2 text-sm font-medium shadow-sm hover:opacity-95">{t('hero.cta.primary')}</a>
              <a href="#cta" className="inline-flex items-center rounded-md border border-white/30 text-white px-4 py-2 text-sm font-medium hover:bg-white/10">{t('hero.cta.secondary')}</a>
            </div>
            <div className="mt-10 grid grid-cols-3 gap-6 max-w-md text-center">
              <div>
                <div className="text-xl md:text-2xl font-extrabold">12<span className="text-[#ff6a33]">+</span></div>
                <div className="text-[11px] md:text-xs text-slate-300">{t('stats.teams')}</div>
              </div>
              <div>
                <div className="text-xl md:text-2xl font-extrabold">45<span className="text-[#ff6a33]">+</span></div>
                <div className="text-[11px] md:text-xs text-slate-300">{t('stats.athletes')}</div>
              </div>
              <div>
                <div className="text-xl md:text-2xl font-extrabold">8<span className="text-[#ff6a33]">+</span></div>
                <div className="text-[11px] md:text-xs text-slate-300">{t('stats.sports')}</div>
              </div>
            </div>
          </div>

          {/* Right phone mock */}
          <div className="flex justify-center md:justify-end">
            <div className="relative">
              <div className="absolute -left-10 top-1/2 -mt-3 h-6 w-6 rounded-full bg-white/10 flex items-center justify-center">
                <div className="h-2 w-2 rounded-full bg-white/80" />
              </div>
              <div className="rounded-[28px] bg-[#1e2030] p-3 shadow-2xl ring-1 ring-black/50 w-[280px] md:w-[320px]">
                {/* phone top bar */}
                <div className="h-6 flex items-center justify-between text-[10px] text-white/80 px-2">
                  <span>11:46</span>
                  <div className="flex items-center gap-1">
                    <span className="h-1.5 w-3 rounded bg-white/60" />
                    <span className="h-2 w-2 rounded-full bg-white/80" />
                  </div>
                </div>
                {/* chat header */}
                <div className="rounded-lg bg-[#0f1624] text-white px-3 py-2">
                  <div className="text-[11px] font-semibold">Futbol Takımı</div>
                  <div className="text-[10px] text-white/70">5 üye aktif</div>
                </div>
                {/* messages */}
                <div className="mt-2 space-y-2">
                  <div className="self-start max-w-[80%] rounded-2xl bg-white px-3 py-2 text-[11px] text-slate-900 shadow">Yarın antrenman var mı?</div>
                  <div className="self-start max-w-[80%] rounded-2xl bg-[#ff6a33] px-3 py-2 text-[11px] text-white shadow">Evet, saat 18:00'da sahada</div>
                  <div className="self-start max-w-[80%] rounded-2xl bg-white px-3 py-2 text-[11px] text-slate-900 shadow">Harika! Ben de geleceğim</div>
                  <div className="mx-auto w-fit rounded-full bg-white/20 text-[10px] text-white px-2 py-1">Ahmet takıma katıldı</div>
                  <div className="rounded-lg border border-white/10 bg-[#0f1624] h-24" />
                </div>
                {/* input */}
                <div className="mt-3 flex items-center gap-2 rounded-full bg-white/80 px-3 py-2">
                  <span className="text-[11px] text-slate-500">Mesaj yazın...</span>
                  <div className="ml-auto h-6 w-6 rounded-full bg-[#ff6a33] flex items-center justify-center">
                    <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M22 2L11 13"/><path d="M22 2l-7 20-4-9-9-4 20-7z"/></svg>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  )
}
