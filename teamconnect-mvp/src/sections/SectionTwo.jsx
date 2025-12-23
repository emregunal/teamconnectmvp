import React from 'react'
import { useI18n } from '../i18n.jsx'

export default function SectionTwo() {
  const { t } = useI18n()
  const steps = [
    { n: '1', title: t('s2.step1.t'), desc: t('s2.step1.d') },
    { n: '2', title: t('s2.step2.t'), desc: t('s2.step2.d') },
    { n: '3', title: t('s2.step3.t'), desc: t('s2.step3.d') },
  ]
  return (
    <section className="bg-[#eaf3fb]">
      <div className="container-pad py-24 md:py-32">
        <div className="text-center">
          <h2 className="text-2xl md:text-4xl font-extrabold tracking-wide text-[#0f2b53] uppercase">{t('s2.title')}</h2>
          <p className="mt-3 text-slate-600 max-w-3xl mx-auto">{t('s2.subtitle')}</p>
        </div>

        {/* Steps */}
        <div className="mt-10 grid md:grid-cols-3 gap-8 text-center">
          {steps.map((s) => (
            <div key={s.n} className="flex flex-col items-center">
              <div className="relative">
                <div className="h-16 w-16 rounded-full bg-[#ff6a33] text-white flex items-center justify-center text-xl font-extrabold shadow" >{s.n}</div>
                <div className="absolute -top-5 -left-6 hidden md:flex h-6 w-6 items-center justify-center rounded-full bg-[#0f2b53] text-white/90">
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/></svg>
                </div>
              </div>
              <div className="mt-3 font-semibold text-[#0f2b53]">{s.title}</div>
              <p className="mt-1 text-sm text-slate-600 max-w-xs">{s.desc}</p>
            </div>
          ))}
        </div>

        {/* Feature card */}
        <div className="mt-14 md:mt-16 rounded-2xl bg-white shadow-xl ring-1 ring-black/5 p-6 md:p-10">
          <div className="grid md:grid-cols-2 gap-10 items-center">
            <div>
              <h3 className="text-xl md:text-2xl font-extrabold text-[#0f2b53]">{t('s2.card.title')}</h3>
              <p className="mt-3 text-slate-600">{t('s2.card.p')}</p>
              <ul className="mt-4 space-y-1 text-sm text-[#0f2b53]">
                <li className="flex items-start gap-2"><span className="mt-2 h-1.5 w-1.5 rounded-full bg-[#ff6a33]"/> {t('s2.card.b1')}</li>
                <li className="flex items-start gap-2"><span className="mt-2 h-1.5 w-1.5 rounded-full bg-[#ff6a33]"/> {t('s2.card.b2')}</li>
                <li className="flex items-start gap-2"><span className="mt-2 h-1.5 w-1.5 rounded-full bg-[#ff6a33]"/> {t('s2.card.b3')}</li>
              </ul>
            </div>
            <div className="flex justify-center md:justify-end">
              <div className="rounded-2xl bg-[#0f2b53] w-[360px] shadow-2xl">
                <div className="px-4 py-3 text-white font-semibold text-sm">TeamChat</div>
                <div className="bg-white/95 px-4 pt-4 pb-6 rounded-b-2xl">
                  <div className="rounded-xl bg-white shadow p-3 text-sm text-slate-700">Yarın antrenman saat kaçta?</div>
                  <div className="mt-3 rounded-xl bg-[#ff6a33] text-white shadow p-3 text-sm">18:00'da sahada buluşalım</div>
                  <div className="mt-3 rounded-xl bg-white shadow p-3 text-sm text-slate-700">Tamam, ben de geleceğim! ⚽</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  )
}
