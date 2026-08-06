<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0" />
  <meta name="description" content="N&S Vibes – Music • Memories • Moments" />
  <meta name="theme-color" content="#081425" />
  <title>N&S Vibes</title>
  <style>
    /* ========== CSS VARIABLES & RESET ========== */
    :root {
      --bg: #081425;
      --primary: #3EA6FF;
      --secondary: #39D98A;
      --text: #ffffff;
      --text-muted: rgba(255, 255, 255, 0.7);
      --glass: rgba(255, 255, 255, 0.08);
      --glass-border: rgba(255, 255, 255, 0.15);
      --glass-strong: rgba(255, 255, 255, 0.12);
      --card-radius: 20px;
      --nav-height: 70px;
      --transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
      --shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
    }

    *, *::before, *::after {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    html {
      scroll-behavior: smooth;
      font-size: 16px;
    }

    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.6;
      min-height: 100vh;
      overflow-x: hidden;
      -webkit-font-smoothing: antialiased;
    }

    img {
      max-width: 100%;
      height: auto;
      display: block;
    }

    a {
      color: inherit;
      text-decoration: none;
    }

    button {
      font-family: inherit;
      cursor: pointer;
      border: none;
      background: none;
      color: inherit;
    }

    ul, ol {
      list-style: none;
    }

    /* ========== UTILITY ========== */
    .container {
      width: 100%;
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 20px;
    }

    .section {
      display: none;
      min-height: calc(100vh - var(--nav-height));
      padding: 40px 0 80px;
      animation: fadeIn 0.5s ease;
    }

    .section.active {
      display: block;
    }

    .section-title {
      font-size: clamp(1.8rem, 4vw, 2.5rem);
      font-weight: 700;
      margin-bottom: 8px;
      background: linear-gradient(135deg, var(--primary), var(--secondary));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .section-subtitle {
      color: var(--text-muted);
      margin-bottom: 32px;
      font-size: 1.05rem;
    }

    /* ========== ANIMATIONS ========== */
    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    @keyframes slideUp {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    @keyframes ripple {
      to { transform: scale(4); opacity: 0; }
    }

    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }

    @keyframes pulse {
      0%, 100% { opacity: 1; }
      50% { opacity: 0.6; }
    }

    @keyframes snowfall {
      0% { transform: translateY(-10vh) rotate(0deg); opacity: 1; }
      100% { transform: translateY(110vh) rotate(360deg); opacity: 0.3; }
    }

    @keyframes confettiFall {
      0% { transform: translateY(-10vh) rotate(0deg); opacity: 1; }
      100% { transform: translateY(110vh) rotate(720deg); opacity: 0; }
    }

    @keyframes firework {
      0% { transform: scale(0); opacity: 1; }
      50% { opacity: 1; }
      100% { transform: scale(1.5); opacity: 0; }
    }

    @keyframes spin {
      to { transform: rotate(360deg); }
    }

    .animate-in {
      animation: slideUp 0.6s ease forwards;
    }

    /* ========== NAVBAR ========== */
    .navbar {
      position: sticky;
      top: 0;
      z-index: 1000;
      height: var(--nav-height);
      background: rgba(8, 20, 37, 0.85);
      backdrop-filter: blur(20px);
      -webkit-backdrop-filter: blur(20px);
      border-bottom: 1px solid var(--glass-border);
      transition: var(--transition);
    }

    .navbar .container {
      display: flex;
      align-items: center;
      justify-content: space-between;
      height: 100%;
    }

    .logo {
      display: flex;
      align-items: center;
      gap: 12px;
      font-weight: 700;
      font-size: 1.25rem;
      letter-spacing: -0.02em;
    }

    .logo svg {
      width: 42px;
      height: 42px;
      flex-shrink: 0;
    }

    .nav-links {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .nav-links a {
      padding: 8px 16px;
      border-radius: 12px;
      font-weight: 500;
      font-size: 0.95rem;
      transition: var(--transition);
      position: relative;
    }

    .nav-links a:hover,
    .nav-links a.active {
      background: var(--glass);
      color: var(--primary);
    }

    .nav-links a.active::after {
      content: "";
      position: absolute;
      bottom: 4px;
      left: 50%;
      transform: translateX(-50%);
      width: 20px;
      height: 3px;
      background: linear-gradient(90deg, var(--primary), var(--secondary));
      border-radius: 2px;
    }

    .search-box {
      position: relative;
      margin-left: 12px;
    }

    .search-box input {
      background: var(--glass);
      border: 1px solid var(--glass-border);
      border-radius: 12px;
      padding: 8px 16px 8px 40px;
      color: var(--text);
      font-size: 0.9rem;
      width: 180px;
      transition: var(--transition);
      outline: none;
    }

    .search-box input:focus {
      width: 240px;
      border-color: var(--primary);
      box-shadow: 0 0 0 3px rgba(62, 166, 255, 0.2);
    }

    .search-box input::placeholder {
      color: var(--text-muted);
    }

    .search-box svg {
      position: absolute;
      left: 12px;
      top: 50%;
      transform: translateY(-50%);
      width: 18px;
      height: 18px;
      opacity: 0.6;
      pointer-events: none;
    }

    .hamburger {
      display: none;
      flex-direction: column;
      gap: 5px;
      padding: 8px;
      z-index: 1001;
    }

    .hamburger span {
      display: block;
      width: 24px;
      height: 2.5px;
      background: var(--text);
      border-radius: 2px;
      transition: var(--transition);
    }

    .hamburger.open span:nth-child(1) {
      transform: translateY(7.5px) rotate(45deg);
    }

    .hamburger.open span:nth-child(2) {
      opacity: 0;
    }

    .hamburger.open span:nth-child(3) {
      transform: translateY(-7.5px) rotate(-45deg);
    }

    /* ========== BUTTONS ========== */
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 12px 24px;
      background: var(--primary);
      color: #fff;
      font-weight: 600;
      font-size: 0.95rem;
      border-radius: 14px;
      transition: var(--transition);
      position: relative;
      overflow: hidden;
      box-shadow: 0 4px 15px rgba(62, 166, 255, 0.3);
    }

    .btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(62, 166, 255, 0.4);
      filter: brightness(1.1);
    }

    .btn:active {
      transform: translateY(0);
    }

    .btn-secondary {
      background: transparent;
      border: 1.5px solid var(--glass-border);
      box-shadow: none;
    }

    .btn-secondary:hover {
      background: var(--glass);
      border-color: var(--primary);
      box-shadow: none;
    }

    .btn-sm {
      padding: 8px 16px;
      font-size: 0.85rem;
      border-radius: 10px;
    }

    .btn .ripple {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.4);
      width: 20px;
      height: 20px;
      pointer-events: none;
      animation: ripple 0.6s linear;
    }

    /* ========== CARDS ========== */
    .card {
      background: var(--glass);
      backdrop-filter: blur(16px);
      -webkit-backdrop-filter: blur(16px);
      border: 1px solid var(--glass-border);
      border-radius: var(--card-radius);
      overflow: hidden;
      transition: var(--transition);
      box-shadow: var(--shadow);
    }

    .card:hover {
      transform: translateY(-6px);
      border-color: rgba(62, 166, 255, 0.3);
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
    }

    .card-img {
      width: 100%;
      height: 180px;
      object-fit: cover;
      background: linear-gradient(135deg, #0a1a2e, #12263f);
    }

    .card-body {
      padding: 20px;
    }

    .card-title {
      font-size: 1.15rem;
      font-weight: 600;
      margin-bottom: 6px;
      line-height: 1.3;
    }

    .card-meta {
      font-size: 0.85rem;
      color: var(--text-muted);
      margin-bottom: 10px;
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
      align-items: center;
    }

    .card-text {
      font-size: 0.92rem;
      color: var(--text-muted);
      line-height: 1.5;
      display: -webkit-box;
      -webkit-line-clamp: 3;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    /* ========== HERO ========== */
    .hero {
      position: relative;
      min-height: 520px;
      display: flex;
      align-items: center;
      justify-content: center;
      text-align: center;
      border-radius: 0 0 32px 32px;
      overflow: hidden;
      margin-bottom: 48px;
    }

    .hero-bg {
      position: absolute;
      inset: 0;
      background-size: cover;
      background-position: center;
      transition: opacity 1s ease;
    }

    .hero-bg::after {
      content: "";
      position: absolute;
      inset: 0;
      background: linear-gradient(180deg, rgba(8, 20, 37, 0.5) 0%, rgba(8, 20, 37, 0.85) 70%, var(--bg) 100%);
    }

    .hero-content {
      position: relative;
      z-index: 2;
      padding: 40px 20px;
      max-width: 700px;
    }

    .hero h1 {
      font-size: clamp(2.5rem, 8vw, 4rem);
      font-weight: 800;
      letter-spacing: -0.03em;
      margin-bottom: 12px;
      background: linear-gradient(135deg, #fff 30%, var(--primary), var(--secondary));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .hero p {
      font-size: clamp(1.1rem, 3vw, 1.4rem);
      color: var(--text-muted);
      margin-bottom: 28px;
      letter-spacing: 0.05em;
    }

    .hero-actions {
      display: flex;
      gap: 12px;
      justify-content: center;
      flex-wrap: wrap;
    }

    /* ========== STATS ========== */
    .stats-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 20px;
      margin-bottom: 48px;
    }

    .stat-card {
      text-align: center;
      padding: 28px 16px;
      background: var(--glass);
      backdrop-filter: blur(16px);
      border: 1px solid var(--glass-border);
      border-radius: var(--card-radius);
      transition: var(--transition);
    }

    .stat-card:hover {
      transform: translateY(-4px);
      border-color: var(--primary);
    }

    .stat-number {
      font-size: 2.2rem;
      font-weight: 800;
      background: linear-gradient(135deg, var(--primary), var(--secondary));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .stat-label {
      font-size: 0.9rem;
      color: var(--text-muted);
      margin-top: 4px;
    }

    /* ========== ABOUT ========== */
    .about-section {
      margin-bottom: 48px;
    }

    .about-content {
      background: var(--glass);
      backdrop-filter: blur(16px);
      border: 1px solid var(--glass-border);
      border-radius: var(--card-radius);
      padding: 32px;
      line-height: 1.8;
      color: var(--text-muted);
    }

    .about-content p + p {
      margin-top: 16px;
    }

    /* ========== PREVIEW GRIDS ========== */
    .preview-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 24px;
      margin-bottom: 48px;
    }

    .preview-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
    }

    .preview-header h2 {
      font-size: 1.5rem;
      font-weight: 700;
    }

    /* ========== NEWS ========== */
    .news-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 24px;
    }

    .news-full {
      display: none;
      max-width: 800px;
      margin: 0 auto;
    }

    .news-full.active {
      display: block;
      animation: fadeIn 0.4s ease;
    }

    .news-full .full-img {
      width: 100%;
      height: 360px;
      object-fit: cover;
      border-radius: var(--card-radius);
      margin-bottom: 24px;
    }

    .news-full h1 {
      font-size: 2rem;
      margin-bottom: 12px;
    }

    .news-full .meta {
      color: var(--text-muted);
      margin-bottom: 24px;
      font-size: 0.95rem;
    }

    .news-full .content {
      line-height: 1.8;
      color: var(--text-muted);
      white-space: pre-wrap;
    }

    .news-list {
      display: block;
    }

    .news-list.hidden {
      display: none;
    }

    /* ========== SONGS / PLAYER ========== */
    .player-section {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 32px;
      align-items: start;
    }

    .player-card {
      background: var(--glass);
      backdrop-filter: blur(20px);
      border: 1px solid var(--glass-border);
      border-radius: 24px;
      padding: 32px;
      text-align: center;
      position: sticky;
      top: calc(var(--nav-height) + 20px);
    }

    .player-cover {
      width: 220px;
      height: 220px;
      border-radius: 16px;
      object-fit: cover;
      margin: 0 auto 24px;
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
      background: linear-gradient(135deg, #0a1a2e, #1a3a5c);
    }

    .player-title {
      font-size: 1.4rem;
      font-weight: 700;
      margin-bottom: 4px;
    }

    .player-artist {
      color: var(--text-muted);
      margin-bottom: 24px;
    }

    .progress-container {
      margin-bottom: 8px;
    }

    .progress-bar {
      width: 100%;
      height: 6px;
      background: rgba(255, 255, 255, 0.15);
      border-radius: 3px;
      cursor: pointer;
      position: relative;
      overflow: hidden;
    }

    .progress-fill {
      height: 100%;
      background: linear-gradient(90deg, var(--primary), var(--secondary));
      border-radius: 3px;
      width: 0%;
      transition: width 0.1s linear;
    }

    .time-row {
      display: flex;
      justify-content: space-between;
      font-size: 0.8rem;
      color: var(--text-muted);
      margin-bottom: 20px;
    }

    .player-controls {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 16px;
      margin-bottom: 24px;
    }

    .ctrl-btn {
      width: 44px;
      height: 44px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      background: var(--glass);
      border: 1px solid var(--glass-border);
      transition: var(--transition);
      font-size: 1.1rem;
    }

    .ctrl-btn:hover {
      background: var(--primary);
      border-color: var(--primary);
      transform: scale(1.08);
    }

    .ctrl-btn.play-btn {
      width: 56px;
      height: 56px;
      background: var(--primary);
      border: none;
      font-size: 1.4rem;
      box-shadow: 0 4px 20px rgba(62, 166, 255, 0.4);
    }

    .ctrl-btn.active {
      color: var(--secondary);
      border-color: var(--secondary);
    }

    .volume-row {
      display: flex;
      align-items: center;
      gap: 12px;
      justify-content: center;
    }

    .volume-slider {
      -webkit-appearance: none;
      width: 120px;
      height: 5px;
      background: rgba(255, 255, 255, 0.15);
      border-radius: 3px;
      outline: none;
    }

    .volume-slider::-webkit-slider-thumb {
      -webkit-appearance: none;
      width: 14px;
      height: 14px;
      border-radius: 50%;
      background: var(--primary);
      cursor: pointer;
    }

    .playlist {
      display: flex;
      flex-direction: column;
      gap: 8px;
      max-height: 520px;
      overflow-y: auto;
      padding-right: 8px;
    }

    .playlist::-webkit-scrollbar {
      width: 6px;
    }

    .playlist::-webkit-scrollbar-thumb {
      background: var(--glass-border);
      border-radius: 3px;
    }

    .playlist-item {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 12px 14px;
      border-radius: 14px;
      background: var(--glass);
      border: 1px solid transparent;
      cursor: pointer;
      transition: var(--transition);
    }

    .playlist-item:hover,
    .playlist-item.active {
      background: var(--glass-strong);
      border-color: var(--primary);
    }

    .playlist-item img {
      width: 48px;
      height: 48px;
      border-radius: 10px;
      object-fit: cover;
      background: #12263f;
    }

    .playlist-item .info {
      flex: 1;
      min-width: 0;
    }

    .playlist-item .info h4 {
      font-size: 0.95rem;
      font-weight: 600;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .playlist-item .info p {
      font-size: 0.8rem;
      color: var(--text-muted);
    }

    .playlist-item .dur {
      font-size: 0.8rem;
      color: var(--text-muted);
    }

    /* ========== EVENTS ========== */
    .events-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
      gap: 24px;
    }

    .event-card .badge {
      position: absolute;
      top: 14px;
      right: 14px;
      padding: 4px 12px;
      border-radius: 20px;
      font-size: 0.75rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.04em;
    }

    .badge-upcoming {
      background: rgba(57, 217, 138, 0.9);
      color: #081425;
    }

    .badge-finished {
      background: rgba(255, 255, 255, 0.2);
      color: var(--text-muted);
    }

    .countdown {
      display: flex;
      gap: 10px;
      margin: 12px 0;
      flex-wrap: wrap;
    }

    .countdown-unit {
      background: rgba(0, 0, 0, 0.3);
      border-radius: 10px;
      padding: 8px 10px;
      text-align: center;
      min-width: 56px;
    }

    .countdown-unit .num {
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--primary);
    }

    .countdown-unit .lab {
      font-size: 0.7rem;
      color: var(--text-muted);
      text-transform: uppercase;
    }

    .event-card {
      position: relative;
    }

    .event-card .card-img {
      height: 200px;
    }

    /* ========== MEMORIES ========== */
    .masonry {
      columns: 3;
      column-gap: 20px;
    }

    .masonry-item {
      break-inside: avoid;
      margin-bottom: 20px;
      border-radius: var(--card-radius);
      overflow: hidden;
      position: relative;
      cursor: pointer;
      background: var(--glass);
      border: 1px solid var(--glass-border);
      transition: var(--transition);
    }

    .masonry-item:hover {
      transform: scale(1.02);
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
    }

    .masonry-item img {
      width: 100%;
      display: block;
      transition: transform 0.4s ease;
    }

    .masonry-item:hover img {
      transform: scale(1.08);
    }

    .masonry-item .overlay {
      position: absolute;
      bottom: 0;
      left: 0;
      right: 0;
      padding: 16px;
      background: linear-gradient(transparent, rgba(0, 0, 0, 0.8));
      opacity: 0;
      transition: var(--transition);
    }

    .masonry-item:hover .overlay {
      opacity: 1;
    }

    .masonry-item .overlay h4 {
      font-size: 1rem;
      font-weight: 600;
    }

    .masonry-item .overlay p {
      font-size: 0.8rem;
      color: var(--text-muted);
    }

    /* Lightbox */
    .lightbox {
      position: fixed;
      inset: 0;
      z-index: 2000;
      background: rgba(0, 0, 0, 0.92);
      display: none;
      align-items: center;
      justify-content: center;
      flex-direction: column;
      padding: 20px;
    }

    .lightbox.active {
      display: flex;
      animation: fadeIn 0.3s ease;
    }

    .lightbox img {
      max-width: 90vw;
      max-height: 75vh;
      border-radius: 12px;
      object-fit: contain;
      box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5);
    }

    .lightbox-info {
      margin-top: 16px;
      text-align: center;
    }

    .lightbox-info h3 {
      font-size: 1.3rem;
    }

    .lightbox-info p {
      color: var(--text-muted);
      font-size: 0.9rem;
    }

    .lightbox-close,
    .lightbox-nav {
      position: absolute;
      background: var(--glass);
      border: 1px solid var(--glass-border);
      width: 48px;
      height: 48px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
      transition: var(--transition);
      backdrop-filter: blur(10px);
    }

    .lightbox-close:hover,
    .lightbox-nav:hover {
      background: var(--primary);
    }

    .lightbox-close {
      top: 20px;
      right: 20px;
    }

    .lightbox-prev {
      left: 20px;
      top: 50%;
      transform: translateY(-50%);
    }

    .lightbox-next {
      right: 20px;
      top: 50%;
      transform: translateY(-50%);
    }

    /* ========== SEARCH RESULTS ========== */
    .search-results {
      display: none;
      padding: 40px 0 80px;
      min-height: calc(100vh - var(--nav-height));
    }

    .search-results.active {
      display: block;
      animation: fadeIn 0.4s ease;
    }

    .search-group {
      margin-bottom: 40px;
    }

    .search-group h3 {
      font-size: 1.2rem;
      margin-bottom: 16px;
      color: var(--primary);
    }

    .search-empty {
      text-align: center;
      padding: 60px 20px;
      color: var(--text-muted);
    }

    /* ========== FOOTER ========== */
    .footer {
      background: rgba(0, 0, 0, 0.3);
      border-top: 1px solid var(--glass-border);
      padding: 48px 0 24px;
      margin-top: 40px;
    }

    .footer-grid {
      display: grid;
      grid-template-columns: 2fr 1fr 1fr;
      gap: 40px;
      margin-bottom: 32px;
    }

    .footer-brand p {
      color: var(--text-muted);
      margin-top: 12px;
      font-size: 0.9rem;
      max-width: 280px;
    }

    .footer h4 {
      font-size: 1rem;
      margin-bottom: 16px;
      font-weight: 600;
    }

    .footer-links a {
      display: block;
      color: var(--text-muted);
      padding: 4px 0;
      font-size: 0.9rem;
      transition: var(--transition);
    }

    .footer-links a:hover {
      color: var(--primary);
    }

    .social-icons {
      display: flex;
      gap: 12px;
    }

    .social-icons a {
      width: 40px;
      height: 40px;
      border-radius: 12px;
      background: var(--glass);
      border: 1px solid var(--glass-border);
      display: flex;
      align-items: center;
      justify-content: center;
      transition: var(--transition);
      font-size: 1.1rem;
    }

    .social-icons a:hover {
      background: var(--primary);
      border-color: var(--primary);
      transform: translateY(-2px);
    }

    .footer-bottom {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding-top: 24px;
      border-top: 1px solid var(--glass-border);
      font-size: 0.85rem;
      color: var(--text-muted);
      flex-wrap: wrap;
      gap: 12px;
    }

    .back-to-top {
      display: flex;
      align-items: center;
      gap: 6px;
      padding: 8px 16px;
      background: var(--glass);
      border-radius: 10px;
      border: 1px solid var(--glass-border);
      transition: var(--transition);
      font-size: 0.85rem;
    }

    .back-to-top:hover {
      background: var(--primary);
      border-color: var(--primary);
    }

    /* ========== HOLIDAY DECORATIONS ========== */
    .holiday-layer {
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: 999;
      overflow: hidden;
    }

    .snowflake, .confetti, .petal {
      position: absolute;
      top: -20px;
      color: #fff;
      user-select: none;
      animation-timing-function: linear;
      animation-iteration-count: infinite;
    }

    .holiday-banner {
      display: none;
      text-align: center;
      padding: 10px 20px;
      background: linear-gradient(90deg, var(--primary), var(--secondary));
      font-weight: 600;
      font-size: 0.9rem;
      position: relative;
      z-index: 1001;
    }

    .holiday-banner.active {
      display: block;
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 992px) {
      .stats-grid {
        grid-template-columns: repeat(2, 1fr);
      }
      .player-section {
        grid-template-columns: 1fr;
      }
      .player-card {
        position: static;
      }
      .masonry {
        columns: 2;
      }
      .footer-grid {
        grid-template-columns: 1fr 1fr;
      }
    }

    @media (max-width: 768px) {
      .nav-links {
        position: fixed;
        top: var(--nav-height);
        left: 0;
        right: 0;
        background: rgba(8, 20, 37, 0.97);
        backdrop-filter: blur(20px);
        flex-direction: column;
        padding: 20px;
        gap: 4px;
        transform: translateY(-120%);
        opacity: 0;
        transition: var(--transition);
        border-bottom: 1px solid var(--glass-border);
        z-index: 999;
      }

      .nav-links.open {
        transform: translateY(0);
        opacity: 1;
      }

      .nav-links a {
        width: 100%;
        text-align: center;
        padding: 14px;
      }

      .search-box {
        width: 100%;
        margin: 12px 0 0;
      }

      .search-box input {
        width: 100%;
      }

      .search-box input:focus {
        width: 100%;
      }

      .hamburger {
        display: flex;
      }

      .hero {
        min-height: 400px;
        border-radius: 0 0 24px 24px;
      }

      .stats-grid {
        grid-template-columns: 1fr 1fr;
        gap: 12px;
      }

      .stat-card {
        padding: 20px 12px;
      }

      .stat-number {
        font-size: 1.8rem;
      }

      .masonry {
        columns: 1;
      }

      .footer-grid {
        grid-template-columns: 1fr;
        gap: 28px;
      }

      .lightbox-prev, .lightbox-next {
        width: 40px;
        height: 40px;
        font-size: 1.1rem;
      }

      .news-full .full-img {
        height: 220px;
      }
    }

    @media (max-width: 480px) {
      .stats-grid {
        grid-template-columns: 1fr;
      }
      .hero-actions {
        flex-direction: column;
        align-items: center;
      }
      .btn {
        width: 100%;
        max-width: 260px;
      }
    }
  </style>
</head>
<body>
  <!-- ========== HOLIDAY BANNER ========== -->
  <div class="holiday-banner" id="holidayBanner"></div>

  <!-- ========== HOLIDAY DECORATIONS LAYER ========== -->
  <div class="holiday-layer" id="holidayLayer"></div>

  <!-- ========== NAVBAR ========== -->
  <nav class="navbar" id="navbar">
    <div class="container">
      <a href="#home" class="logo" data-page="home">
        <!-- SVG LOGO -->
        <svg viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg" aria-label="N&S Vibes Logo">
          <defs>
            <linearGradient id="logoGrad" x1="0%" y1="0%" x2="100%" y2="100%">
              <stop offset="0%" stop-color="#3EA6FF"/>
              <stop offset="100%" stop-color="#39D98A"/>
            </linearGradient>
          </defs>
          <circle cx="32" cy="32" r="30" stroke="url(#logoGrad)" stroke-width="2.5" fill="rgba(62,166,255,0.08)"/>
          <!-- Note shape -->
          <path d="M28 18v22a6 6 0 1 1-3-5.2V24l16-4v14a6 6 0 1 1-3-5.2V18l-10 2.5z" fill="url(#logoGrad)"/>
          <!-- Small sparkle -->
          <circle cx="46" cy="16" r="2.5" fill="#39D98A"/>
          <circle cx="18" cy="48" r="1.8" fill="#3EA6FF"/>
        </svg>
        <span>N&S Vibes</span>
      </a>

      <div class="nav-links" id="navLinks">
        <a href="#home" data-page="home" class="active">Home</a>
        <a href="#news" data-page="news">News</a>
        <a href="#songs" data-page="songs">Songs</a>
        <a href="#events" data-page="events">Events</a>
        <a href="#memories" data-page="memories">Memories</a>
        <div class="search-box">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35"/>
          </svg>
          <input type="search" id="globalSearch" placeholder="Search..." autocomplete="off" />
        </div>
      </div>

      <button class="hamburger" id="hamburger" aria-label="Menu">
        <span></span><span></span><span></span>
      </button>
    </div>
  </nav>

  <!-- ========== SEARCH RESULTS ========== -->
  <div class="search-results" id="searchResults">
    <div class="container">
      <h2 class="section-title">Search Results</h2>
      <p class="section-subtitle" id="searchQueryLabel"></p>
      <div id="searchContent"></div>
    </div>
  </div>

  <!-- ========== HOME ========== -->
  <section class="section active" id="page-home">
    <div class="hero" id="hero">
      <div class="hero-bg" id="heroBg"></div>
      <div class="hero-content">
        <h1>N&S Vibes</h1>
        <p>Music • Memories • Moments</p>
        <div class="hero-actions">
          <button class="btn" data-page="songs">Listen Now</button>
          <button class="btn btn-secondary" data-page="memories">Explore Memories</button>
        </div>
      </div>
    </div>

    <div class="container">
      <!-- Stats -->
      <div class="stats-grid" id="statsGrid">
        <div class="stat-card animate-in">
          <div class="stat-number" id="statSongs">0</div>
          <div class="stat-label">Songs</div>
        </div>
        <div class="stat-card animate-in">
          <div class="stat-number" id="statNews">0</div>
          <div class="stat-label">News</div>
        </div>
        <div class="stat-card animate-in">
          <div class="stat-number" id="statEvents">0</div>
          <div class="stat-label">Events</div>
        </div>
        <div class="stat-card animate-in">
          <div class="stat-number" id="statMemories">0</div>
          <div class="stat-label">Memories</div>
        </div>
      </div>

      <!-- About -->
      <div class="about-section">
        <h2 class="section-title">About Us</h2>
        <div class="about-content" id="aboutContent"></div>
      </div>

      <!-- Latest News Preview -->
      <div class="preview-header">
        <h2>Latest News</h2>
        <button class="btn btn-sm btn-secondary" data-page="news">View All</button>
      </div>
      <div class="preview-grid" id="homeNews"></div>

      <!-- Upcoming Events Preview -->
      <div class="preview-header">
        <h2>Upcoming Events</h2>
        <button class="btn btn-sm btn-secondary" data-page="events">View All</button>
      </div>
      <div class="preview-grid" id="homeEvents"></div>

      <!-- Latest Memories Preview -->
      <div class="preview-header">
        <h2>Latest Memories</h2>
        <button class="btn btn-sm btn-secondary" data-page="memories">View All</button>
      </div>
      <div class="preview-grid" id="homeMemories"></div>
    </div>
  </section>

  <!-- ========== NEWS ========== -->
  <section class="section" id="page-news">
    <div class="container">
      <div class="news-list" id="newsList">
        <h2 class="section-title">News</h2>
        <p class="section-subtitle">Stay updated with the latest from N&S Vibes</p>
        <div class="news-grid" id="newsGrid"></div>
      </div>
      <div class="news-full" id="newsFull">
        <button class="btn btn-secondary btn-sm" id="newsBack" style="margin-bottom:20px">← Back to News</button>
        <img class="full-img" id="newsFullImg" src="" alt="" />
        <h1 id="newsFullTitle"></h1>
        <div class="meta" id="newsFullMeta"></div>
        <div class="content" id="newsFullContent"></div>
      </div>
    </div>
  </section>

  <!-- ========== SONGS ========== -->
  <section class="section" id="page-songs">
    <div class="container">
      <h2 class="section-title">Songs</h2>
      <p class="section-subtitle">Listen to the soundtrack of our moments</p>
      <div class="player-section">
        <div class="player-card">
          <img class="player-cover" id="playerCover" src="" alt="Cover" />
          <div class="player-title" id="playerTitle">Select a song</div>
          <div class="player-artist" id="playerArtist">—</div>
          <div class="progress-container">
            <div class="progress-bar" id="progressBar">
              <div class="progress-fill" id="progressFill"></div>
            </div>
          </div>
          <div class="time-row">
            <span id="currentTime">0:00</span>
            <span id="durationTime">0:00</span>
          </div>
          <div class="player-controls">
            <button class="ctrl-btn" id="btnShuffle" title="Shuffle">🔀</button>
            <button class="ctrl-btn" id="btnPrev" title="Previous">⏮</button>
            <button class="ctrl-btn play-btn" id="btnPlay" title="Play">▶</button>
            <button class="ctrl-btn" id="btnNext" title="Next">⏭</button>
            <button class="ctrl-btn" id="btnRepeat" title="Repeat">🔁</button>
          </div>
          <div class="volume-row">
            <span>🔊</span>
            <input type="range" class="volume-slider" id="volumeSlider" min="0" max="1" step="0.01" value="0.8" />
          </div>
        </div>
        <div class="playlist" id="playlist"></div>
      </div>
    </div>
    <audio id="audioPlayer" preload="metadata"></audio>
  </section>

  <!-- ========== EVENTS ========== -->
  <section class="section" id="page-events">
    <div class="container">
      <h2 class="section-title">Events</h2>
      <p class="section-subtitle">Join us for unforgettable moments</p>
      <div class="events-grid" id="eventsGrid"></div>
    </div>
  </section>

  <!-- ========== MEMORIES ========== -->
  <section class="section" id="page-memories">
    <div class="container">
      <h2 class="section-title">Memories</h2>
      <p class="section-subtitle">Cherished moments captured in time</p>
      <div class="masonry" id="memoriesMasonry"></div>
    </div>
  </section>

  <!-- ========== LIGHTBOX ========== -->
  <div class="lightbox" id="lightbox">
    <button class="lightbox-close" id="lbClose" aria-label="Close">✕</button>
    <button class="lightbox-nav lightbox-prev" id="lbPrev" aria-label="Previous">‹</button>
    <button class="lightbox-nav lightbox-next" id="lbNext" aria-label="Next">›</button>
    <img id="lbImg" src="" alt="" />
    <div class="lightbox-info">
      <h3 id="lbTitle"></h3>
      <p id="lbDate"></p>
    </div>
  </div>

  <!-- ========== FOOTER ========== -->
  <footer class="footer">
    <div class="container">
      <div class="footer-grid">
        <div class="footer-brand">
          <div class="logo">
            <svg viewBox="0 0 64 64" width="36" height="36" fill="none" xmlns="http://www.w3.org/2000/svg">
              <defs>
                <linearGradient id="logoGrad2" x1="0%" y1="0%" x2="100%" y2="100%">
                  <stop offset="0%" stop-color="#3EA6FF"/>
                  <stop offset="100%" stop-color="#39D98A"/>
                </linearGradient>
              </defs>
              <circle cx="32" cy="32" r="30" stroke="url(#logoGrad2)" stroke-width="2.5" fill="rgba(62,166,255,0.08)"/>
              <path d="M28 18v22a6 6 0 1 1-3-5.2V24l16-4v14a6 6 0 1 1-3-5.2V18l-10 2.5z" fill="url(#logoGrad2)"/>
              <circle cx="46" cy="16" r="2.5" fill="#39D98A"/>
              <circle cx="18" cy="48" r="1.8" fill="#3EA6FF"/>
            </svg>
            <span>N&S Vibes</span>
          </div>
          <p>Music • Memories • Moments. A community celebrating the soundtrack of life.</p>
        </div>
        <div>
          <h4>Navigate</h4>
          <div class="footer-links">
            <a href="#home" data-page="home">Home</a>
            <a href="#news" data-page="news">News</a>
            <a href="#songs" data-page="songs">Songs</a>
            <a href="#events" data-page="events">Events</a>
            <a href="#memories" data-page="memories">Memories</a>
          </div>
        </div>
        <div>
          <h4>Connect</h4>
          <div class="social-icons">
            <a href="#" title="Instagram" aria-label="Instagram">📷</a>
            <a href="#" title="Twitter / X" aria-label="Twitter">🐦</a>
            <a href="#" title="YouTube" aria-label="YouTube">▶️</a>
            <a href="#" title="Spotify" aria-label="Spotify">🎧</a>
          </div>
        </div>
      </div>
      <div class="footer-bottom">
        <span>© <span id="year"></span> N&S Vibes. All rights reserved.</span>
        <button class="back-to-top" id="backToTop">↑ Back to top</button>
      </div>
    </div>
  </footer>

  <script>
    /* ================================================================
       ████████████████████████████████████████████████████████████
       ██              ADMIN SECTION – EDIT HERE                 ██
       ██  Everything below is the only place you need to edit.  ██
       ██  No backend. No database. No login. Static only.       ██
       ████████████████████████████████████████████████████████████
       ================================================================ */

    /* ---------- SETTINGS ---------- */
    const settings = {
      appName: "N&S Vibes",
      primary: "#3EA6FF",
      secondary: "#39D98A"
    };

    /* ---------- ABOUT (Home page text) ---------- */
    const about = {
      paragraphs: [
        "Welcome to N&S Vibes – a community built around music, memories, and moments. Edit this text in the admin section of index.html."
      ]
    };

    /* ---------- NEWS ----------
       Add objects to this array. Each needs: id, title, image, date, author, preview, content
       image = normal URL or base64 data:image/...
    */
    const news = [
      {
        id: 1,
        title: "Our first Official website",
        image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkSuI9uOhEjbJYK1J77p-QKk3ml-84Ewaao0Mvg6595USZA-oqM_KZ7eA&s=10",
        date: "2026-08-01",
        author: "Nikolaj C.",
        preview: "Read a content, you will see, what is new here.",
        content: "The official N&S Vibes website is now live. This is our first real digital home, built for the community and everything we share together. Here you will find our songs, the latest news, upcoming events, and a growing collection of memories. The site is simple, clean, and made to feel personal. We wanted a place where people can listen, stay updated, and look back on the moments that matter. This is only the beginning, and more content will be added over time. Thank you for being part of N&S Vibes."
      }
    ];

    /* ---------- SONGS ----------
       Add objects to this array. Each needs: title, artist, cover, url, duration
       url = any direct MP3 URL
    */
    const songs = [
      {
        title: "Sample Song",
        artist: "Sample Artist",
        cover: "https://images.unsplash.com/photo-1459749411175-04741729dee9?w=400&q=80",
        url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
        duration: "3:42"
      }
    ];

    /* ---------- EVENTS ----------
       Add objects to this array. Each needs: title, image, date, time, location, description
       date format: YYYY-MM-DD   time format: HH:MM (24h)
    */
    const events = [
      {
        title: "Sample Event",
        image: "https://images.unsplash.com/photo-1459749411175-04741729dee9?w=800&q=80",
        date: "2026-09-15",
        time: "18:00",
        location: "Sample Location",
        description: "This is a sample event description. Replace with your own details."
      }
    ];

    /* ---------- MEMORIES ----------
       Add objects to this array. Each needs: title, date, image
       image = normal URL or base64 data:image/png;base64,...
    */
    const memories = [
      {
        title: "Sample Memory",
        date: "2026-07-01",
        image: "https://images.unsplash.com/photo-1459749411175-04741729dee9?w=600&q=80"
      }
    ];

    /* ================================================================
       END OF ADMIN SECTION – Do not edit below unless you know JS
       ================================================================ */

    /* ================================================================
       APPLICATION LOGIC
       ================================================================ */

    // Apply settings colors
    document.documentElement.style.setProperty("--primary", settings.primary);
    document.documentElement.style.setProperty("--secondary", settings.secondary);

    /* ---------- SPA ROUTING ---------- */
    const pages = ["home", "news", "songs", "events", "memories"];
    let currentPage = "home";

    function navigateTo(page, push = true) {
      if (!pages.includes(page)) page = "home";
      currentPage = page;

      // Hide search results
      document.getElementById("searchResults").classList.remove("active");
      document.getElementById("globalSearch").value = "";

      // Show/hide sections
      document.querySelectorAll(".section").forEach(s => s.classList.remove("active"));
      const target = document.getElementById("page-" + page);
      if (target) target.classList.add("active");

      // Update nav active state
      document.querySelectorAll(".nav-links a[data-page]").forEach(a => {
        a.classList.toggle("active", a.dataset.page === page);
      });

      // Close mobile menu
      document.getElementById("navLinks").classList.remove("open");
      document.getElementById("hamburger").classList.remove("open");

      // Reset news full view
      if (page === "news") {
        document.getElementById("newsList").classList.remove("hidden");
        document.getElementById("newsFull").classList.remove("active");
      }

      if (push) {
        try {
          history.pushState({ page }, "", "#" + page);
        } catch (err) {
          // Sandboxed / about:srcdoc environments block pushState — fall back to hash only
          try { location.hash = page; } catch (_) {}
        }
      }

      window.scrollTo({ top: 0, behavior: "smooth" });
    }

    // Click handlers for navigation
    document.querySelectorAll("[data-page]").forEach(el => {
      el.addEventListener("click", e => {
        e.preventDefault();
        navigateTo(el.dataset.page);
      });
    });

    // Browser back/forward
    window.addEventListener("popstate", e => {
      const page = (e.state && e.state.page) || location.hash.replace("#", "") || "home";
      navigateTo(page, false);
    });

    // Initial route
    const initialHash = location.hash.replace("#", "");
    if (pages.includes(initialHash)) {
      navigateTo(initialHash, false);
    }

    /* ---------- HAMBURGER ---------- */
    document.getElementById("hamburger").addEventListener("click", () => {
      document.getElementById("navLinks").classList.toggle("open");
      document.getElementById("hamburger").classList.toggle("open");
    });

    /* ---------- BUTTON RIPPLE ---------- */
    document.addEventListener("click", e => {
      const btn = e.target.closest(".btn");
      if (!btn) return;
      const ripple = document.createElement("span");
      ripple.className = "ripple";
      const rect = btn.getBoundingClientRect();
      const size = Math.max(rect.width, rect.height);
      ripple.style.width = ripple.style.height = size + "px";
      ripple.style.left = (e.clientX - rect.left - size / 2) + "px";
      ripple.style.top = (e.clientY - rect.top - size / 2) + "px";
      btn.appendChild(ripple);
      setTimeout(() => ripple.remove(), 600);
    });

    /* ---------- ABOUT ---------- */
    function renderAbout() {
      const el = document.getElementById("aboutContent");
      el.innerHTML = about.paragraphs.map(p => `<p>${p}</p>`).join("");
    }

    /* ---------- STATS ---------- */
    function renderStats() {
      document.getElementById("statSongs").textContent = songs.length;
      document.getElementById("statNews").textContent = news.length;
      document.getElementById("statEvents").textContent = events.length;
      document.getElementById("statMemories").textContent = memories.length;
    }

    /* ---------- NEWS ---------- */
    function formatDate(d) {
      const options = { year: "numeric", month: "short", day: "numeric" };
      return new Date(d).toLocaleDateString("en-US", options);
    }

    function renderNews() {
      const grid = document.getElementById("newsGrid");
      grid.innerHTML = news.map(n => `
        <article class="card" data-id="${n.id}">
          <img class="card-img" src="${n.image}" alt="${n.title}" loading="lazy" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22400%22 height=%22200%22%3E%3Crect fill=%22%2312263f%22 width=%22400%22 height=%22200%22/%3E%3C/svg%3E'" />
          <div class="card-body">
            <h3 class="card-title">${n.title}</h3>
            <div class="card-meta">
              <span>${formatDate(n.date)}</span>
              <span>•</span>
              <span>${n.author}</span>
            </div>
            <p class="card-text">${n.preview}</p>
            <button class="btn btn-sm" style="margin-top:14px" data-news-id="${n.id}">Read More</button>
          </div>
        </article>
      `).join("");

      grid.querySelectorAll("[data-news-id]").forEach(btn => {
        btn.addEventListener("click", () => openNewsArticle(+btn.dataset.newsId));
      });
    }

    function openNewsArticle(id) {
      const n = news.find(x => x.id === id);
      if (!n) return;
      document.getElementById("newsList").classList.add("hidden");
      document.getElementById("newsFull").classList.add("active");
      document.getElementById("newsFullImg").src = n.image;
      document.getElementById("newsFullTitle").textContent = n.title;
      document.getElementById("newsFullMeta").textContent = `${formatDate(n.date)} · ${n.author}`;
      document.getElementById("newsFullContent").textContent = n.content;
      window.scrollTo({ top: 0, behavior: "smooth" });
    }

    document.getElementById("newsBack").addEventListener("click", () => {
      document.getElementById("newsList").classList.remove("hidden");
      document.getElementById("newsFull").classList.remove("active");
    });

    function renderHomeNews() {
      const el = document.getElementById("homeNews");
      const latest = [...news].sort((a, b) => new Date(b.date) - new Date(a.date)).slice(0, 3);
      el.innerHTML = latest.map(n => `
        <article class="card">
          <img class="card-img" src="${n.image}" alt="${n.title}" loading="lazy" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22400%22 height=%22200%22%3E%3Crect fill=%22%2312263f%22 width=%22400%22 height=%22200%22/%3E%3C/svg%3E'" />
          <div class="card-body">
            <h3 class="card-title">${n.title}</h3>
            <div class="card-meta">${formatDate(n.date)}</div>
            <p class="card-text">${n.preview}</p>
            <button class="btn btn-sm" style="margin-top:12px" data-page="news" data-news-id="${n.id}">Read More</button>
          </div>
        </article>
      `).join("");
      el.querySelectorAll("[data-news-id]").forEach(btn => {
        btn.addEventListener("click", e => {
          e.preventDefault();
          navigateTo("news");
          setTimeout(() => openNewsArticle(+btn.dataset.newsId), 100);
        });
      });
    }

    /* ---------- SONGS / MUSIC PLAYER ---------- */
    const audio = document.getElementById("audioPlayer");
    let currentIndex = 0;
    let isPlaying = false;
    let isShuffle = false;
    let isRepeat = false;
    let shuffledOrder = [];

    function loadSong(index) {
      if (index < 0 || index >= songs.length) return;
      currentIndex = index;
      const s = songs[index];
      document.getElementById("playerCover").src = s.cover;
      document.getElementById("playerTitle").textContent = s.title;
      document.getElementById("playerArtist").textContent = s.artist;
      audio.src = s.url;
      document.querySelectorAll(".playlist-item").forEach((item, i) => {
        item.classList.toggle("active", i === index);
      });
    }

    function playSong() {
      audio.play().then(() => {
        isPlaying = true;
        document.getElementById("btnPlay").textContent = "⏸";
      }).catch(() => {});
    }

    function pauseSong() {
      audio.pause();
      isPlaying = false;
      document.getElementById("btnPlay").textContent = "▶";
    }

    function togglePlay() {
      if (isPlaying) pauseSong();
      else playSong();
    }

    function nextSong() {
      if (isShuffle) {
        if (shuffledOrder.length === 0) {
          shuffledOrder = songs.map((_, i) => i).sort(() => Math.random() - 0.5);
        }
        currentIndex = shuffledOrder.pop();
      } else {
        currentIndex = (currentIndex + 1) % songs.length;
      }
      loadSong(currentIndex);
      if (isPlaying) playSong();
    }

    function prevSong() {
      if (Number.isFinite(audio.currentTime) && audio.currentTime > 3) {
        audio.currentTime = 0;
        return;
      }
      currentIndex = (currentIndex - 1 + songs.length) % songs.length;
      loadSong(currentIndex);
      if (isPlaying) playSong();
    }

    function formatTime(sec) {
      if (!Number.isFinite(sec)) return "0:00";
      const m = Math.floor(sec / 60);
      const s = Math.floor(sec % 60);
      return m + ":" + (s < 10 ? "0" : "") + s;
    }

    audio.addEventListener("timeupdate", () => {
      const dur = audio.duration;
      const pct = (Number.isFinite(dur) && dur > 0)
        ? (audio.currentTime / dur) * 100
        : 0;
      document.getElementById("progressFill").style.width = pct + "%";
      document.getElementById("currentTime").textContent = formatTime(audio.currentTime);
    });

    audio.addEventListener("loadedmetadata", () => {
      document.getElementById("durationTime").textContent = formatTime(audio.duration);
    });

    audio.addEventListener("ended", () => {
      if (isRepeat) {
        audio.currentTime = 0;
        playSong();
      } else {
        nextSong();
      }
    });

    document.getElementById("progressBar").addEventListener("click", e => {
      const dur = audio.duration;
      if (!Number.isFinite(dur) || dur <= 0) return;
      const rect = e.currentTarget.getBoundingClientRect();
      const pct = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
      audio.currentTime = pct * dur;
    });

    document.getElementById("btnPlay").addEventListener("click", togglePlay);
    document.getElementById("btnNext").addEventListener("click", nextSong);
    document.getElementById("btnPrev").addEventListener("click", prevSong);

    document.getElementById("btnShuffle").addEventListener("click", () => {
      isShuffle = !isShuffle;
      document.getElementById("btnShuffle").classList.toggle("active", isShuffle);
      if (isShuffle) shuffledOrder = songs.map((_, i) => i).sort(() => Math.random() - 0.5);
    });

    document.getElementById("btnRepeat").addEventListener("click", () => {
      isRepeat = !isRepeat;
      document.getElementById("btnRepeat").classList.toggle("active", isRepeat);
    });

    document.getElementById("volumeSlider").addEventListener("input", e => {
      audio.volume = e.target.value;
    });
    audio.volume = 0.8;

    function renderPlaylist() {
      const el = document.getElementById("playlist");
      el.innerHTML = songs.map((s, i) => `
        <div class="playlist-item ${i === 0 ? "active" : ""}" data-index="${i}">
          <img src="${s.cover}" alt="" loading="lazy" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%2248%22 height=%2248%22%3E%3Crect fill=%22%2312263f%22 width=%2248%22 height=%2248%22/%3E%3C/svg%3E'" />
          <div class="info">
            <h4>${s.title}</h4>
            <p>${s.artist}</p>
          </div>
          <span class="dur">${s.duration}</span>
        </div>
      `).join("");

      el.querySelectorAll(".playlist-item").forEach(item => {
        item.addEventListener("click", () => {
          loadSong(+item.dataset.index);
          playSong();
        });
      });
    }

    /* ---------- EVENTS ---------- */
    function getCountdown(dateStr, timeStr) {
      const target = new Date(dateStr + "T" + (timeStr || "00:00") + ":00");
      const now = new Date();
      const diff = target - now;
      if (diff <= 0) return null;
      const days = Math.floor(diff / 86400000);
      const hours = Math.floor((diff % 86400000) / 3600000);
      const mins = Math.floor((diff % 3600000) / 60000);
      const secs = Math.floor((diff % 60000) / 1000);
      return { days, hours, mins, secs };
    }

    function isUpcoming(dateStr, timeStr) {
      return new Date(dateStr + "T" + (timeStr || "00:00") + ":00") > new Date();
    }

    function renderEvents() {
      const grid = document.getElementById("eventsGrid");
      // Sort: upcoming first
      const sorted = [...events].sort((a, b) => {
        const da = new Date(a.date + "T" + a.time);
        const db = new Date(b.date + "T" + b.time);
        return da - db;
      });

      grid.innerHTML = sorted.map((ev, idx) => {
        const upcoming = isUpcoming(ev.date, ev.time);
        const cd = getCountdown(ev.date, ev.time);
        return `
          <article class="card event-card">
            <div style="position:relative">
              <img class="card-img" src="${ev.image}" alt="${ev.title}" loading="lazy" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22400%22 height=%22200%22%3E%3Crect fill=%22%2312263f%22 width=%22400%22 height=%22200%22/%3E%3C/svg%3E'" />
              <span class="badge ${upcoming ? "badge-upcoming" : "badge-finished"}">${upcoming ? "Upcoming" : "Finished"}</span>
            </div>
            <div class="card-body">
              <h3 class="card-title">${ev.title}</h3>
              <div class="card-meta">
                <span>📅 ${formatDate(ev.date)}</span>
                <span>🕒 ${ev.time}</span>
              </div>
              <div class="card-meta">📍 ${ev.location}</div>
              ${cd ? `
                <div class="countdown" data-date="${ev.date}" data-time="${ev.time}">
                  <div class="countdown-unit"><div class="num">${cd.days}</div><div class="lab">Days</div></div>
                  <div class="countdown-unit"><div class="num">${cd.hours}</div><div class="lab">Hrs</div></div>
                  <div class="countdown-unit"><div class="num">${cd.mins}</div><div class="lab">Min</div></div>
                  <div class="countdown-unit"><div class="num">${cd.secs}</div><div class="lab">Sec</div></div>
                </div>
              ` : ""}
              <p class="card-text">${ev.description}</p>
            </div>
          </article>
        `;
      }).join("");
    }

    function updateCountdowns() {
      document.querySelectorAll(".countdown").forEach(el => {
        const cd = getCountdown(el.dataset.date, el.dataset.time);
        if (!cd) {
          el.innerHTML = '<span style="color:var(--text-muted)">Event started or finished</span>';
          return;
        }
        const units = el.querySelectorAll(".num");
        if (units.length === 4) {
          units[0].textContent = cd.days;
          units[1].textContent = cd.hours;
          units[2].textContent = cd.mins;
          units[3].textContent = cd.secs;
        }
      });
    }

    function renderHomeEvents() {
      const el = document.getElementById("homeEvents");
      const upcoming = events.filter(e => isUpcoming(e.date, e.time))
        .sort((a, b) => new Date(a.date) - new Date(b.date))
        .slice(0, 3);
      if (upcoming.length === 0) {
        el.innerHTML = '<p style="color:var(--text-muted)">No upcoming events right now. Check back soon!</p>';
        return;
      }
      el.innerHTML = upcoming.map(ev => {
        const cd = getCountdown(ev.date, ev.time);
        return `
          <article class="card event-card">
            <div style="position:relative">
              <img class="card-img" src="${ev.image}" alt="${ev.title}" loading="lazy" />
              <span class="badge badge-upcoming">Upcoming</span>
            </div>
            <div class="card-body">
              <h3 class="card-title">${ev.title}</h3>
              <div class="card-meta">📅 ${formatDate(ev.date)} · 🕒 ${ev.time}</div>
              <div class="card-meta">📍 ${ev.location}</div>
              ${cd ? `
                <div class="countdown" data-date="${ev.date}" data-time="${ev.time}">
                  <div class="countdown-unit"><div class="num">${cd.days}</div><div class="lab">D</div></div>
                  <div class="countdown-unit"><div class="num">${cd.hours}</div><div class="lab">H</div></div>
                  <div class="countdown-unit"><div class="num">${cd.mins}</div><div class="lab">M</div></div>
                </div>
              ` : ""}
            </div>
          </article>
        `;
      }).join("");
    }

    /* ---------- MEMORIES ---------- */
    let lbIndex = 0;

    function renderMemories() {
      const el = document.getElementById("memoriesMasonry");
      el.innerHTML = memories.map((m, i) => `
        <div class="masonry-item" data-index="${i}">
          <img src="${m.image}" alt="${m.title}" loading="lazy" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22400%22 height=%22300%22%3E%3Crect fill=%22%2312263f%22 width=%22400%22 height=%22300%22/%3E%3C/svg%3E'" />
          <div class="overlay">
            <h4>${m.title}</h4>
            <p>${formatDate(m.date)}</p>
          </div>
        </div>
      `).join("");

      el.querySelectorAll(".masonry-item").forEach(item => {
        item.addEventListener("click", () => openLightbox(+item.dataset.index));
      });
    }

    function openLightbox(index) {
      lbIndex = index;
      const m = memories[index];
      document.getElementById("lbImg").src = m.image;
      document.getElementById("lbTitle").textContent = m.title;
      document.getElementById("lbDate").textContent = formatDate(m.date);
      document.getElementById("lightbox").classList.add("active");
      document.body.style.overflow = "hidden";
    }

    function closeLightbox() {
      document.getElementById("lightbox").classList.remove("active");
      document.body.style.overflow = "";
    }

    function lbNav(dir) {
      lbIndex = (lbIndex + dir + memories.length) % memories.length;
      openLightbox(lbIndex);
    }

    document.getElementById("lbClose").addEventListener("click", closeLightbox);
    document.getElementById("lbPrev").addEventListener("click", () => lbNav(-1));
    document.getElementById("lbNext").addEventListener("click", () => lbNav(1));
    document.getElementById("lightbox").addEventListener("click", e => {
      if (e.target.id === "lightbox") closeLightbox();
    });

    document.addEventListener("keydown", e => {
      if (!document.getElementById("lightbox").classList.contains("active")) return;
      if (e.key === "Escape") closeLightbox();
      if (e.key === "ArrowLeft") lbNav(-1);
      if (e.key === "ArrowRight") lbNav(1);
    });

    function renderHomeMemories() {
      const el = document.getElementById("homeMemories");
      const latest = [...memories].sort((a, b) => new Date(b.date) - new Date(a.date)).slice(0, 3);
      el.innerHTML = latest.map((m, i) => {
        const realIndex = memories.indexOf(m);
        return `
          <article class="card" style="cursor:pointer" data-mem-index="${realIndex}">
            <img class="card-img" src="${m.image}" alt="${m.title}" loading="lazy" />
            <div class="card-body">
              <h3 class="card-title">${m.title}</h3>
              <div class="card-meta">${formatDate(m.date)}</div>
            </div>
          </article>
        `;
      }).join("");
      el.querySelectorAll("[data-mem-index]").forEach(card => {
        card.addEventListener("click", () => {
          navigateTo("memories");
          setTimeout(() => openLightbox(+card.dataset.memIndex), 150);
        });
      });
    }

    /* ---------- GLOBAL SEARCH ---------- */
    const searchInput = document.getElementById("globalSearch");
    let searchTimeout;

    searchInput.addEventListener("input", () => {
      clearTimeout(searchTimeout);
      searchTimeout = setTimeout(() => {
        const q = searchInput.value.trim().toLowerCase();
        if (q.length < 1) {
          document.getElementById("searchResults").classList.remove("active");
          document.querySelectorAll(".section").forEach(s => s.classList.remove("active"));
          document.getElementById("page-" + currentPage).classList.add("active");
          return;
        }
        performSearch(q);
      }, 200);
    });

    function performSearch(q) {
      // Hide all pages
      document.querySelectorAll(".section").forEach(s => s.classList.remove("active"));
      const resultsEl = document.getElementById("searchResults");
      resultsEl.classList.add("active");
      document.getElementById("searchQueryLabel").textContent = `Results for “${q}”`;

      const newsHits = news.filter(n =>
        n.title.toLowerCase().includes(q) ||
        n.preview.toLowerCase().includes(q) ||
        n.content.toLowerCase().includes(q) ||
        n.author.toLowerCase().includes(q)
      );
      const songHits = songs.filter(s =>
        s.title.toLowerCase().includes(q) ||
        s.artist.toLowerCase().includes(q)
      );
      const eventHits = events.filter(e =>
        e.title.toLowerCase().includes(q) ||
        e.description.toLowerCase().includes(q) ||
        e.location.toLowerCase().includes(q)
      );
      const memHits = memories.filter(m =>
        m.title.toLowerCase().includes(q)
      );

      let html = "";
      if (newsHits.length) {
        html += `<div class="search-group"><h3>News (${newsHits.length})</h3><div class="news-grid">`;
        html += newsHits.map(n => `
          <article class="card">
            <img class="card-img" src="${n.image}" alt="" loading="lazy" />
            <div class="card-body">
              <h3 class="card-title">${n.title}</h3>
              <div class="card-meta">${formatDate(n.date)}</div>
              <p class="card-text">${n.preview}</p>
              <button class="btn btn-sm" style="margin-top:10px" data-goto-news="${n.id}">Read</button>
            </div>
          </article>
        `).join("");
        html += `</div></div>`;
      }
      if (songHits.length) {
        html += `<div class="search-group"><h3>Songs (${songHits.length})</h3><div class="playlist">`;
        html += songHits.map(s => {
          const idx = songs.indexOf(s);
          return `
            <div class="playlist-item" data-goto-song="${idx}">
              <img src="${s.cover}" alt="" />
              <div class="info"><h4>${s.title}</h4><p>${s.artist}</p></div>
              <span class="dur">${s.duration}</span>
            </div>
          `;
        }).join("");
        html += `</div></div>`;
      }
      if (eventHits.length) {
        html += `<div class="search-group"><h3>Events (${eventHits.length})</h3><div class="events-grid">`;
        html += eventHits.map(e => `
          <article class="card">
            <img class="card-img" src="${e.image}" alt="" />
            <div class="card-body">
              <h3 class="card-title">${e.title}</h3>
              <div class="card-meta">${formatDate(e.date)} · ${e.location}</div>
              <p class="card-text">${e.description}</p>
            </div>
          </article>
        `).join("");
        html += `</div></div>`;
      }
      if (memHits.length) {
        html += `<div class="search-group"><h3>Memories (${memHits.length})</h3><div class="preview-grid">`;
        html += memHits.map(m => {
          const idx = memories.indexOf(m);
          return `
            <article class="card" style="cursor:pointer" data-goto-mem="${idx}">
              <img class="card-img" src="${m.image}" alt="" />
              <div class="card-body">
                <h3 class="card-title">${m.title}</h3>
                <div class="card-meta">${formatDate(m.date)}</div>
              </div>
            </article>
          `;
        }).join("");
        html += `</div></div>`;
      }

      if (!html) {
        html = `<div class="search-empty"><p>No results found for “${q}”</p></div>`;
      }

      document.getElementById("searchContent").innerHTML = html;

      // Bind result clicks
      document.querySelectorAll("[data-goto-news]").forEach(b => {
        b.addEventListener("click", () => {
          navigateTo("news");
          setTimeout(() => openNewsArticle(+b.dataset.gotoNews), 100);
        });
      });
      document.querySelectorAll("[data-goto-song]").forEach(b => {
        b.addEventListener("click", () => {
          navigateTo("songs");
          loadSong(+b.dataset.gotoSong);
          playSong();
        });
      });
      document.querySelectorAll("[data-goto-mem]").forEach(b => {
        b.addEventListener("click", () => {
          navigateTo("memories");
          setTimeout(() => openLightbox(+b.dataset.gotoMem), 100);
        });
      });
    }

    /* ---------- HOLIDAY ENGINE ---------- */
    function getHolidayTheme() {
      const now = new Date();
      const month = now.getMonth() + 1; // 1-12
      const day = now.getDate();
      const hour = now.getHours();
      const minute = now.getMinutes();
      const timeVal = hour * 60 + minute;

      // Christmas: 20 Dec 00:00 – 31 Dec 22:30
      if (month === 12 && day >= 20) {
        if (day < 31 || (day === 31 && timeVal <= 22 * 60 + 30)) {
          return "christmas";
        }
      }

      // New Year: 1 Jan 00:00 – 4 Jan 22:30
      if (month === 1 && day <= 4) {
        if (day < 4 || (day === 4 && timeVal <= 22 * 60 + 30)) {
          return "newyear";
        }
      }

      // Winter: 1 Feb – 27 Feb 22:30
      if (month === 2 && day <= 27) {
        if (day < 27 || (day === 27 && timeVal <= 22 * 60 + 30)) {
          return "winter";
        }
      }

      // Spring: March, April, May (until last day 22:30)
      if (month === 3 || month === 4 || month === 5) {
        const lastDay = new Date(now.getFullYear(), month, 0).getDate();
        if (day < lastDay || (day === lastDay && timeVal <= 22 * 60 + 30)) {
          return "spring";
        }
      }

      // Summer: June, July, August
      if (month === 6 || month === 7 || month === 8) {
        const lastDay = new Date(now.getFullYear(), month, 0).getDate();
        if (day < lastDay || (day === lastDay && timeVal <= 22 * 60 + 30)) {
          return "summer";
        }
      }

      return "default";
    }

    const holidayConfig = {
      christmas: {
        banner: "🎄 Merry Christmas from N&S Vibes! 🎁",
        bg: "https://kids.nationalgeographic.com/content/dam/kids/photos/articles/Celebrations/A-G/christmas-1.ngsversion.1497046979847.adapt.1900.1.jpg",
        colors: { primary: "#E74C3C", secondary: "#27AE60" },
        particles: "snow"
      },
      newyear: {
        banner: "🎆 Happy New Year! Let’s make 2026 unforgettable ✨",
        bg: "https://c.tadst.com/gfx/1200x630/fireworks-in-the-sky.jpg",
        colors: { primary: "#F1C40F", secondary: "#9B59B6" },
        particles: "confetti"
      },
      winter: {
        banner: "❄️ Winter Vibes are here",
        bg: "https://www.impackt.de/media/6a/a6/11/1670326665/Reisen%20im%20Winter.jpg?ts=1750692313",
        colors: { primary: "#5DADE2", secondary: "#AED6F1" },
        particles: "snow"
      },
      spring: {
        banner: "🌸 Spring is in the air – new beginnings",
        bg: "https://cdn.shopify.com/s/files/1/0778/2679/files/flowers_spring_1024x1024.jpg?v=1584303872",
        colors: { primary: "#58D68D", secondary: "#F1948A" },
        particles: "petals"
      },
      summer: {
        banner: "☀️ Summer vibes on full blast",
        bg: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1600&q=80",
        colors: { primary: "#F39C12", secondary: "#3498DB" },
        particles: "none"
      },
      default: {
        banner: "",
        bg: "",
        colors: { primary: "#3EA6FF", secondary: "#39D98A" },
        particles: "none"
      }
    };

    function applyHoliday() {
      const theme = getHolidayTheme();
      const cfg = holidayConfig[theme];

      // Banner
      const banner = document.getElementById("holidayBanner");
      if (cfg.banner) {
        banner.textContent = cfg.banner;
        banner.classList.add("active");
      } else {
        banner.classList.remove("active");
      }

      // Hero background
      const heroBg = document.getElementById("heroBg");
      if (cfg.bg) {
        heroBg.style.backgroundImage = `url('${cfg.bg}')`;
      } else {
        heroBg.style.backgroundImage = "linear-gradient(135deg, #081425 0%, #0d2137 50%, #12263f 100%)";
      }

      // Theme colors (subtle override)
      if (theme !== "default") {
        document.documentElement.style.setProperty("--primary", cfg.colors.primary);
        document.documentElement.style.setProperty("--secondary", cfg.colors.secondary);
      }

      // Particles
      createParticles(cfg.particles);
    }

    function createParticles(type) {
      const layer = document.getElementById("holidayLayer");
      layer.innerHTML = "";
      if (type === "none") return;

      const count = type === "confetti" ? 40 : 35;
      for (let i = 0; i < count; i++) {
        const el = document.createElement("div");
        const size = 6 + Math.random() * 10;
        el.style.left = Math.random() * 100 + "vw";
        el.style.fontSize = size + "px";
        el.style.animationDuration = (8 + Math.random() * 12) + "s";
        el.style.animationDelay = (Math.random() * 8) + "s";
        el.style.opacity = 0.4 + Math.random() * 0.5;

        if (type === "snow") {
          el.className = "snowflake";
          el.textContent = "❄";
          el.style.animationName = "snowfall";
        } else if (type === "confetti") {
          el.className = "confetti";
          const colors = ["#F1C40F", "#E74C3C", "#9B59B6", "#3498DB", "#2ECC71", "#E67E22"];
          el.style.background = colors[Math.floor(Math.random() * colors.length)];
          el.style.width = size + "px";
          el.style.height = size * 0.6 + "px";
          el.style.borderRadius = "2px";
          el.style.animationName = "confettiFall";
        } else if (type === "petals") {
          el.className = "petal";
          el.textContent = ["🌸", "🌺", "🌼", "🍃"][Math.floor(Math.random() * 4)];
          el.style.animationName = "snowfall";
        }
        layer.appendChild(el);
      }
    }

    /* ---------- FOOTER ---------- */
    document.getElementById("year").textContent = new Date().getFullYear();
    document.getElementById("backToTop").addEventListener("click", () => {
      window.scrollTo({ top: 0, behavior: "smooth" });
    });

    /* ---------- INIT ---------- */
    function init() {
      renderAbout();
      renderStats();
      renderNews();
      renderHomeNews();
      renderPlaylist();
      loadSong(0);
      renderEvents();
      renderHomeEvents();
      renderMemories();
      renderHomeMemories();
      applyHoliday();

      // Update countdowns every second
      setInterval(updateCountdowns, 1000);
      // Re-check holiday every minute (in case of date boundary)
      setInterval(applyHoliday, 60000);
    }

    init();
  </script>
</body>
</html>
