<#import "template.ftl" as layout>
<#function permissionLabel raw>
    <#if raw == "ats.jobs.read">
        <#return "View jobs and employer clients">
    <#elseif raw == "ats.jobs.write">
        <#return "Create and edit job drafts">
    <#elseif raw == "ats.candidates.read">
        <#return "View candidates">
    <#elseif raw == "ats.candidates.write">
        <#return "Create and edit candidates">
    <#elseif raw == "ats.applications.read">
        <#return "View applications">
    <#elseif raw == "ats.applications.write">
        <#return "Create applications and update expected salary">
    <#else>
        <#return raw>
    </#if>
</#function>
<#function appLabel>
    <#if client.name?has_content && client.name != client.clientId>
        <#return client.name>
    <#elseif client.clientId == "ats-cursor">
        <#return "Cursor">
    <#elseif client.clientId == "ats-codex">
        <#return "Codex">
    <#elseif client.clientId == "ats-claude">
        <#return "Claude">
    <#else>
        <#return client.clientId>
    </#if>
</#function>
<@layout.registrationLayout showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>Allow ${appLabel()} to use your ATS account</h1>
    <p>You stay signed in as your recruiter. The app only sees the company you belong to.</p>
  </div>

  <#if oauth.clientScopesRequested?? && (oauth.clientScopesRequested?size > 0)>
    <ul class="auth-steps" aria-label="Requested permissions">
      <#list oauth.clientScopesRequested as clientScope>
        <li class="auth-step">${permissionLabel(clientScope.consentScreenText)}</li>
      </#list>
    </ul>
  </#if>

  <form class="auth-form" action="${url.oauthAction}" method="post">
    <input type="hidden" name="code" value="${oauth.code}">
    <div class="auth-actions">
      <button class="auth-btn auth-btn-primary" type="submit" name="accept" id="kc-login">Allow</button>
      <button class="auth-btn auth-btn-secondary" type="submit" name="cancel" id="kc-cancel">Don't allow</button>
    </div>
  </form>
</#if>
</@layout.registrationLayout>
