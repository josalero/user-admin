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
  <link href="${url.resourcesPath}/css/site.css" rel="stylesheet" type="text/css">
</head>
<body class="auth-shell ${bodyClass}">
  <header class="auth-header">
    <div class="site-brand" role="img" aria-label="Jobs and Opportunities — Connecting Tech Talent">
      <svg class="site-brand-mark" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 40 40" width="40" height="40" fill="none" aria-hidden="true">
        <rect width="40" height="40" rx="9" fill="var(--jo-primary)" />
        <g stroke="var(--jo-logo-ink)" stroke-width="1.45" stroke-linecap="round" stroke-linejoin="round">
          <circle cx="9.4" cy="20" r="2.75" />
          <path d="M9.4 17.1V14.6" />
          <path d="M6.9 20H8.2" />
          <path d="M9.4 22.9V25.4" />
          <path d="M12.2 20C12.2 15.1 15.8 13.4 18.4 16.1C19.8 17.6 20.8 17.6 22.2 16.1C24.8 13.4 28.4 15.1 28.4 20C28.4 24.9 24.8 26.6 22.2 23.9C20.8 22.4 19.8 22.4 18.4 23.9C15.8 26.6 12.2 24.9 12.2 20Z" />
          <circle cx="30.6" cy="20" r="3.15" />
          <circle cx="30.6" cy="20" r="1.45" />
        </g>
        <circle cx="9.4" cy="20" r="0.85" fill="var(--jo-logo-ink)" />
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

  <script id="environment" type="application/json">
    {
      "realm": {
        "resourcesPath": "${url.resourcesPath}",
        "i18n": {
          "enabled": <#if realm.internationalizationEnabled>true<#else>false</#if>,
          "locale": <#if realm.internationalizationEnabled>"${locale.currentLanguageTag}"<#else>null</#if>
        },
        "rememberMe": <#if realm.rememberMe>true<#else>false</#if>
      }
    }
  </script>
</body>
</html>
</#macro>
