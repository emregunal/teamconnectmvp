import React from 'react'
import { useI18n } from '../i18n.jsx'

const FeatureIcon = ({ children }) => (
  <div className="h-10 w-10 shrink-0 rounded-full bg-[#ff6a33] text-white flex items-center justify-center ring-4 ring-white/60">{children}</div>
)

export default function SectionOne() {
  const { t } = useI18n()
  const features = [
  {
    title: t('s1.instant.title'),
    desc: t('s1.instant.desc'),
    icon: (
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M21 15a4 4 0 0 1-4 4H7l-4 4V7a4 4 0 0 1 4-4h10a4 4 0 0 1 4 4z"/>
      </svg>
    ),
  },
  {
    title: t('s1.plan.title'),
    desc: t('s1.plan.desc'),
    icon: (
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <rect x="3" y="4" width="18" height="18" rx="2"/>
        <path d="M16 2v4M8 2v4M3 10h18"/>
      </svg>
    ),
  },
  {
    title: t('s1.manage.title'),
    desc: t('s1.manage.desc'),
    icon: (
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M17 21v-2a4 4 0 0 0-4-4H7a4 4 0 0 0-4 4v2"/>
        <circle cx="9" cy="7" r="4"/>
        <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
        <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
      </svg>
    ),
  },
  {
    title: t('s1.loc.title'),
    desc: t('s1.loc.desc'),
    icon: (
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M21 10c0 7-9 12-9 12S3 17 3 10a9 9 0 1 1 18 0z"/>
        <circle cx="12" cy="10" r="3"/>
      </svg>
    ),
  },
  {
    title: t('s1.stats.title'),
    desc: t('s1.stats.desc'),
    icon: (
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M18 20V10M12 20V4M6 20v-6"/>
      </svg>
    ),
  },
  {
    title: t('s1.notify.title'),
    desc: t('s1.notify.desc'),
    icon: (
      <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M18 8a6 6 0 1 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"/>
        <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
      </svg>
    ),
  },
]
  return (
    <section className="bg-white">
      <div className="container-pad py-24 md:py-32">
        <div className="text-center">
          <h2 className="text-2xl md:text-4xl font-extrabold tracking-wide text-[#0f1624] uppercase">{t('s1.title')}</h2>
          <p className="mt-3 text-slate-600 max-w-3xl mx-auto">{t('s1.subtitle')}</p>
        </div>

        <div className="mt-10 grid gap-6 md:gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {features.map((f) => (
            <div key={f.title} className="rounded-xl border border-slate-200 bg-[#e7f1fb]/40 p-5 md:p-6">
              <div className="flex items-start gap-4">
                <FeatureIcon>{f.icon}</FeatureIcon>
                <div>
                  <div className="font-semibold text-[17px] text-[#0f1624]">{f.title}</div>
                  <p className="mt-1 text-sm text-slate-600 pr-2">{f.desc}</p>
                </div>
              </div>
            </div>
          ))}
        </div>

        <div className="mt-10 flex justify-center">
          <a href="#cta" className="inline-flex items-center rounded-md bg-[#ff6a33] text-white px-5 py-2.5 text-sm font-semibold shadow-sm hover:opacity-95">{t('s1.cta')}</a>
        </div>
      </div>
    </section>
  )
}
