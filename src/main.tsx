import { ArrowUpRight, MapPin } from 'lucide-react';
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import { capabilities, profile } from './content';
import './styles.css';

function App() {
  return (
    <main>
      <div className="ambient ambient-one" aria-hidden="true" />
      <div className="ambient ambient-two" aria-hidden="true" />
      <nav aria-label="Primary navigation" className="nav shell">
        <a className="monogram" href="#top" aria-label="Mainuddin Talukdar, home">MT</a>
        <a className="quiet-link" href={profile.githubUrl} target="_blank" rel="noreferrer">
          GitHub <ArrowUpRight aria-hidden="true" size={16} />
        </a>
      </nav>

      <section className="hero shell" id="top">
        <div className="eyebrow"><span className="status-dot" aria-hidden="true" />Portfolio in progress</div>
        <h1>{profile.headline}</h1>
        <p className="intro">{profile.summary}</p>
        <div className="identity">
          <div><p className="name">{profile.name}</p><p className="role">{profile.role}</p></div>
          <p className="location"><MapPin aria-hidden="true" size={17} /> {profile.location}</p>
        </div>
      </section>

      <section className="capabilities shell" aria-label="Areas of expertise">
        {capabilities.map((capability, index) => (
          <article key={capability}><span>0{index + 1}</span><h2>{capability}</h2></article>
        ))}
      </section>

      <footer className="footer shell">
        <p>Full portfolio and selected work are coming soon.</p>
        <p>© {new Date().getFullYear()} {profile.name}</p>
      </footer>
    </main>
  );
}

createRoot(document.getElementById('root')!).render(<StrictMode><App /></StrictMode>);
