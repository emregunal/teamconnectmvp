import React from 'react'
import { I18nProvider } from './i18n.jsx'
import Navbar from './components/Navbar.jsx'
import Hero from './sections/Hero.jsx'
import SectionOne from './sections/SectionOne.jsx'
import SectionTwo from './sections/SectionTwo.jsx'
import SectionFour from './sections/SectionFour.jsx'
// Removed extra sections as requested

export default function App() {
  return (
    <I18nProvider>
      <div className="text-slate-800 font-body bg-white">
        <Navbar />
        <main>
          <Hero />
          <SectionOne />
          <SectionTwo />
          <SectionFour />
        </main>
      </div>
    </I18nProvider>
  )
}
