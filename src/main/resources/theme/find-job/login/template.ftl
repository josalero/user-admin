<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false showCover=true cardClass="">
<!DOCTYPE html>
<html <#if realm.internationalizationEnabled>lang="${locale.currentLanguageTag}"<#else>lang="en"</#if>>
<head>
  <meta charset="utf-8">
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex, nofollow">
  <title>Jobs &amp; Opportunities</title>
  <link rel="icon" href="${url.resourcesPath}/img/favicon.ico" />
  <link href="${url.resourcesPath}/css/auth-index.css?v=20261216a" rel="stylesheet" type="text/css">
  <style id="jo-auth-inline">
/* Jobs & Opportunities — Índice Keycloak theme (matches jobs-admin-console AuthFrame) */

:root {
  color-scheme: light;
  --jo-font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
  --jo-radius-small: 10px;
  --jo-radius-control: 14px;
  --jo-radius-panel: 20px;
  --jo-radius-feature: 28px;
  --jo-radius-pill: 999px;
  --jo-focus-ring: var(--jo-primary);

  --jo-primary: #282820;
  --jo-primary-hover: #424337;
  --jo-accent: #a14f2e;
  --jo-accent-strong: #743a25;
  --jo-accent-soft: #f5dccb;
  --jo-text: #282820;
  --jo-text-muted: #5c554b;
  --jo-text-subtle: #696156;
  --jo-border: #d9cfc0;
  --jo-border-strong: #a9a08f;
  --jo-divider: #e4dbce;
  --jo-surface: #fffdf7;
  --jo-surface-subtle: #faf6ed;
  --jo-surface-hover: #eee7da;
  --jo-bg-start: #f6f2e8;
  --jo-chrome-bg: #282820;
  --jo-chrome-border: rgb(255 253 247 / 18%);
  --jo-chrome-text-active: #fffdf7;
  --jo-chrome-text-muted: #ddd5c4;
  --jo-on-primary: #fffdf7;
  --jo-shadow: rgb(40 40 32 / 7%);
  --jo-shadow-md: rgb(40 40 32 / 13%);
  --jo-danger: #b91c1c;
  --jo-danger-soft: color-mix(in srgb, var(--jo-danger) 10%, var(--jo-surface));
  --jo-danger-border: color-mix(in srgb, var(--jo-danger) 25%, var(--jo-border));
  --jo-success: #15803d;
  --jo-success-soft: color-mix(in srgb, var(--jo-success) 11%, var(--jo-surface));
  --jo-success-border: color-mix(in srgb, var(--jo-success) 28%, var(--jo-border));
  --jo-warning: #9a480a;
  --jo-warning-soft: color-mix(in srgb, var(--jo-warning) 11%, var(--jo-surface));
  --jo-warning-border: color-mix(in srgb, var(--jo-warning) 28%, var(--jo-border));
  --jo-info-soft: color-mix(in srgb, var(--jo-primary) 6%, var(--jo-surface));
  --jo-info-border: color-mix(in srgb, var(--jo-primary) 22%, var(--jo-border));
  --jo-feature-bg: var(--jo-chrome-bg);
  --jo-feature-text: var(--jo-chrome-text-active);
  --jo-feature-muted: var(--jo-chrome-text-muted);
  --jo-feature-action: #ffb991;
  --jo-feature-action-text: #302218;
  --jo-logo-ink: var(--jo-feature-action);
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html {
  height: 100%;
}

body {
  margin: 0;
  min-height: 100%;
  font-family: var(--jo-font-family);
  color: var(--jo-text);
  background: var(--jo-bg-start);
  -webkit-font-smoothing: antialiased;
}

a {
  color: var(--jo-primary);
  text-decoration: underline;
  text-underline-offset: 0.16em;
}

a:hover {
  color: var(--jo-primary-hover);
}

/* —— Shell (AuthFrame) —— */

.auth-shell {
  display: grid;
  grid-template-rows: auto 1fr;
  min-height: 100vh;
  min-height: 100dvh;
}

.auth-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
  padding: 0.875rem clamp(1rem, 3vw, 1.5rem);
  border-bottom: 1px solid var(--jo-border);
  background: var(--jo-surface);
}

.auth-main {
  display: grid;
  place-items: start center;
  padding: 0 1rem 2rem;
}

.auth-card {
  display: grid;
  grid-template-columns: minmax(0, 1fr);
  width: min(calc(100% - 0rem), 66rem);
  margin-block: clamp(1.5rem, 8vh, 4rem) auto;
  overflow: hidden;
  border: 1px solid var(--jo-border);
  border-radius: var(--jo-radius-feature);
  background: var(--jo-surface);
  box-shadow: 0 1.25rem 3rem var(--jo-shadow);
}

.auth-card--compact {
  width: min(100%, 32rem);
}

.auth-card--wide {
  width: min(100%, 40rem);
}

.auth-panel {
  display: grid;
  gap: 1.65rem;
  align-content: start;
  padding: clamp(1.25rem, 5vw, 3.5rem);
  animation: auth-enter 280ms ease-out;
}

.auth-cover {
  display: none;
}

@media (min-width: 54rem) {
  .auth-card:not(.auth-card--compact):not(.auth-card--wide) {
    grid-template-columns: minmax(0, 1fr) minmax(0, 1.06fr);
    min-height: 32rem;
    margin-block: auto;
  }

  .auth-main {
    place-items: center;
    padding-block: 2rem;
  }

  .auth-cover {
    position: relative;
    display: grid;
    align-content: space-between;
    justify-items: start;
    gap: clamp(1.75rem, 5vw, 4rem);
    padding: clamp(2rem, 4.25vw, 3.5rem);
    background: var(--jo-feature-bg);
    color: var(--jo-feature-text);
    isolation: isolate;
  }

  .auth-cover::before {
    position: absolute;
    z-index: -1;
    inset: 0;
    background:
      radial-gradient(
        ellipse at top right,
        color-mix(in srgb, var(--jo-feature-action) 20%, transparent),
        transparent 68%
      ),
      linear-gradient(to right, var(--jo-chrome-border) 1px, transparent 1px) 0 0 /
        3rem 3rem,
      linear-gradient(to bottom, var(--jo-chrome-border) 1px, transparent 1px) 0
        0 / 3rem 3rem;
    mask-image: linear-gradient(var(--jo-feature-text), transparent 82%);
    content: '';
  }
}

@keyframes auth-enter {
  from {
    opacity: 0.85;
    transform: translateY(4px);
  }
}

@media (prefers-reduced-motion: reduce) {
  .auth-panel {
    animation: none;
  }
}

/* —— Brand —— */

.site-brand {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.site-brand-mark {
  flex-shrink: 0;
  display: block;
  border-radius: 9px;
}

.site-brand-wordmark {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  letter-spacing: 0.08em;
  color: var(--jo-text);
  line-height: 1.1;
  font-size: 0.95rem;
  font-weight: 800;
  text-transform: uppercase;
}

.site-brand-wordmark-title {
  display: block;
}

.site-brand-wordmark-amp {
  color: var(--jo-primary);
  font-weight: 900;
  letter-spacing: 0;
}

.site-brand-tagline {
  display: block;
  margin-top: 0.2rem;
  font-size: 0.68rem;
  font-weight: 500;
  letter-spacing: 0.04em;
  line-height: 1.2;
  text-transform: none;
  color: var(--jo-text-muted);
}

/* —— Cover copy —— */

.auth-cover__diagram {
  position: relative;
  display: flex;
  align-items: center;
  gap: clamp(0.85rem, 2.65vw, 2rem);
  margin-block-start: clamp(1.375rem, 5vw, 3.5rem);
}

.auth-cover__diagram::before {
  position: absolute;
  z-index: -1;
  inset-inline: 10%;
  height: 1px;
  background: var(--jo-feature-muted);
  content: '';
}

.auth-cover__diagram > span {
  display: grid;
  width: clamp(3.25rem, 6vw, 4.5rem);
  aspect-ratio: 1;
  place-items: center;
  border: 1px solid var(--jo-chrome-border);
  border-radius: var(--jo-radius-panel);
  background: var(--jo-feature-bg);
  color: var(--jo-feature-text);
  font-size: clamp(1.25rem, 2.7vw, 1.75rem);
}

.auth-cover__diagram > span:nth-child(2) {
  background: var(--jo-feature-action);
  color: var(--jo-feature-action-text);
}

.auth-cover__copy h2 {
  max-width: 12ch;
  margin: 0;
  color: var(--jo-feature-text);
  font-size: clamp(2.4rem, 4.4vw, 3.9rem);
  font-weight: 700;
  letter-spacing: -0.055em;
  line-height: 0.99;
}

.auth-cover__copy p {
  max-width: 31ch;
  margin: 1rem 0 0;
  color: var(--jo-feature-muted);
  font-size: 1rem;
  font-weight: 400;
  line-height: 1.55;
}

/* —— Form —— */

.auth-intro h1 {
  margin: 0;
  font-size: clamp(2.25rem, 4vw, 3.25rem);
  font-weight: 700;
  letter-spacing: -0.04em;
  line-height: 1.05;
  color: var(--jo-text);
}

.auth-intro p {
  margin: 0.625rem 0 0;
  color: var(--jo-text-muted);
  font-size: 0.9375rem;
  line-height: 1.5;
}

.auth-form {
  display: grid;
  gap: 1.05rem;
}

.auth-field {
  display: grid;
  gap: 0.4rem;
}

.auth-label-row {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 0.25rem 0.75rem;
  min-height: 1.5rem;
}

.auth-label {
  font-size: 0.875rem;
  font-weight: 650;
  color: var(--jo-text);
}

.auth-input,
.auth-textarea {
  width: 100%;
  min-height: 3rem;
  padding: 0.75rem 1rem;
  border: 1px solid var(--jo-border-strong);
  border-radius: var(--jo-radius-control);
  background: var(--jo-surface-subtle);
  color: var(--jo-text);
  font: inherit;
  font-size: 1rem;
  transition: border-color 120ms ease;
}

.auth-input::placeholder,
.auth-textarea::placeholder {
  color: var(--jo-text-subtle);
}

.auth-input:hover,
.auth-textarea:hover {
  border-color: var(--jo-primary);
}

.auth-input:focus-visible,
.auth-textarea:focus-visible,
.auth-btn:focus-visible,
.auth-link:focus-visible,
.auth-checkbox:focus-visible,
.password-toggle:focus-visible {
  outline: 2px solid var(--jo-focus-ring);
  outline-offset: 2px;
}

.auth-input--otp {
  text-align: center;
  font-size: 1.25rem;
  font-variant-numeric: tabular-nums;
  letter-spacing: 0.35em;
}

.password-field {
  position: relative;
}

.password-field .auth-input {
  padding-inline-end: 3rem;
}

.password-toggle {
  position: absolute;
  inset-inline-end: 0.375rem;
  top: 50%;
  display: grid;
  width: 2.25rem;
  height: 2.25rem;
  place-items: center;
  border: 0;
  border-radius: var(--jo-radius-pill);
  background: transparent;
  color: var(--jo-text-muted);
  cursor: pointer;
  transform: translateY(-50%);
}

.password-toggle:hover {
  background: var(--jo-surface-hover);
  color: var(--jo-text);
}

.password-toggle svg {
  width: 1.15rem;
  height: 1.15rem;
}

.auth-check {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.875rem;
  color: var(--jo-text);
}

.auth-checkbox {
  width: 1rem;
  height: 1rem;
  accent-color: var(--jo-primary);
}

.auth-actions {
  display: grid;
  gap: 0.65rem;
  margin-top: 0.2rem;
}

.auth-actions--row {
  grid-template-columns: 1fr 1fr;
}

.auth-btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  min-height: 3rem;
  padding: 0.75rem 1.25rem;
  border: 1px solid transparent;
  border-radius: var(--jo-radius-control);
  font: inherit;
  font-size: 0.9375rem;
  font-weight: 650;
  cursor: pointer;
  text-decoration: none;
  transition: background-color 120ms ease, border-color 120ms ease, color 120ms ease;
}

.auth-btn:active {
  transform: scale(0.99);
}

.auth-btn-primary {
  background: var(--jo-primary);
  color: var(--jo-on-primary);
}

.auth-btn-primary:hover {
  background: var(--jo-primary-hover);
  color: var(--jo-on-primary);
}

.auth-btn-secondary {
  border-color: var(--jo-border-strong);
  background: var(--jo-surface);
  color: var(--jo-text);
}

.auth-btn-secondary:hover {
  background: var(--jo-surface-hover);
  color: var(--jo-text);
}

.auth-link {
  width: fit-content;
  color: var(--jo-primary);
  font-size: 0.8125rem;
  font-weight: 650;
  text-decoration: underline;
  text-underline-offset: 0.16em;
  background: none;
  border: 0;
  padding: 0;
  cursor: pointer;
}

.auth-link:hover {
  color: var(--jo-primary-hover);
}

.auth-footer {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 0.75rem 1.25rem;
  padding-top: 1rem;
  border-top: 1px solid var(--jo-divider);
  color: var(--jo-text-muted);
  font-size: 0.8125rem;
}

.auth-note {
  margin: 0;
  color: var(--jo-text-muted);
  font-size: 0.8125rem;
  line-height: 1.45;
}

.auth-alert {
  padding: 0.85rem 1rem;
  border: 1px solid var(--jo-danger-border);
  border-radius: var(--jo-radius-small);
  background: var(--jo-danger-soft);
  color: var(--jo-danger);
  font-size: 0.875rem;
  line-height: 1.45;
}

.auth-alert--info {
  border-color: var(--jo-info-border);
  background: var(--jo-info-soft);
  color: var(--jo-text);
}

.auth-alert--success {
  border-color: var(--jo-success-border);
  background: var(--jo-success-soft);
  color: var(--jo-success);
}

.auth-alert--warning {
  border-color: var(--jo-warning-border);
  background: var(--jo-warning-soft);
  color: var(--jo-warning);
}

.auth-steps {
  display: grid;
  gap: 0.85rem;
  margin: 0;
  padding: 0;
  list-style: none;
}

.auth-step {
  padding: 1rem;
  border: 1px solid var(--jo-border);
  border-radius: var(--jo-radius-panel);
  background: var(--jo-surface-subtle);
  list-style: none;
  font-size: 0.875rem;
  color: var(--jo-text);
  line-height: 1.45;
}

.auth-step h3 {
  margin: 0 0 0.4rem;
  font-size: 0.875rem;
  font-weight: 700;
  color: var(--jo-text);
}

.auth-step p,
.auth-step ul {
  margin: 0;
  color: var(--jo-text-muted);
  font-size: 0.875rem;
  line-height: 1.5;
}

.auth-step ul {
  padding-left: 1.1rem;
  margin-top: 0.4rem;
}

.auth-qr {
  display: grid;
  place-items: center;
  gap: 0.75rem;
  margin-top: 0.75rem;
}

.auth-qr img {
  width: 12.5rem;
  height: 12.5rem;
  padding: 0.75rem;
  border: 1px solid var(--jo-border);
  border-radius: var(--jo-radius-panel);
  background: #fff;
}

.auth-secret {
  display: block;
  width: 100%;
  padding: 0.75rem 1rem;
  border: 1px solid var(--jo-border);
  border-radius: var(--jo-radius-small);
  background: var(--jo-surface);
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-size: 0.8125rem;
  word-break: break-all;
  color: var(--jo-text);
}

.kc-feedback-text {
  margin: 0;
}

  </style>
</head>
<body class="auth-shell ${bodyClass}">
  <header class="auth-header">
    <div class="site-brand" role="img" aria-label="Jobs and Opportunities — Connecting Tech Talent">
      <svg class="site-brand-mark" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 40 40" width="40" height="40" fill="none" aria-hidden="true">
        <rect width="40" height="40" rx="9" fill="#282820" />
        <g stroke="#ffb991" stroke-width="1.45" stroke-linecap="round" stroke-linejoin="round">
          <circle cx="9.4" cy="20" r="2.75" />
          <path d="M9.4 17.1V14.6" />
          <path d="M6.9 20H8.2" />
          <path d="M9.4 22.9V25.4" />
          <path d="M12.2 20C12.2 15.1 15.8 13.4 18.4 16.1C19.8 17.6 20.8 17.6 22.2 16.1C24.8 13.4 28.4 15.1 28.4 20C28.4 24.9 24.8 26.6 22.2 23.9C20.8 22.4 19.8 22.4 18.4 23.9C15.8 26.6 12.2 24.9 12.2 20Z" />
          <circle cx="30.6" cy="20" r="3.15" />
          <circle cx="30.6" cy="20" r="1.45" />
        </g>
        <circle cx="9.4" cy="20" r="0.85" fill="#ffb991" />
      </svg>
      <span class="site-brand-wordmark">
        <span class="site-brand-wordmark-title">
          Jobs <span class="site-brand-wordmark-amp">&amp;</span> Opportunities
        </span>
        <span class="site-brand-tagline">Connecting Tech Talent</span>
      </span>
    </div>
  </header>

  <main class="auth-main">
    <div class="auth-card <#if cardClass?has_content>${cardClass}<#elseif !showCover>auth-card--compact</#if>">
      <div class="auth-panel">
        <#nested "form">
      </div>
      <#if showCover>
        <aside class="auth-cover" aria-hidden="true">
          <div class="auth-cover__diagram">
            <span>1</span>
            <span>2</span>
            <span>3</span>
          </div>
          <div class="auth-cover__copy">
            <h2>Hire with clarity</h2>
            <p>Sign in to manage roles, candidates, and hiring pipelines in one place.</p>
          </div>
        </aside>
      </#if>
    </div>
  </main>
</body>
</html>
</#macro>
