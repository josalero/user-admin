<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false showCover=true; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("errorTitle")! "Something went wrong"}</h1>
    <p class="auth-note">
      <#if message?has_content>
        ${kcSanitize(message.summary)?no_esc}
      <#else>
        We could not complete this sign-in request.
      </#if>
    </p>
  </div>
  <#if client?? && client.baseUrl?has_content>
    <div class="auth-actions">
      <a class="auth-btn auth-btn-primary" href="${client.baseUrl}">${msg("backToApplication")}</a>
    </div>
  <#elseif skipLink??>
  <#else>
    <div class="auth-actions">
      <a class="auth-btn auth-btn-primary" href="${url.loginUrl}">${msg("backToLogin")}</a>
    </div>
  </#if>
</#if>
</@layout.registrationLayout>
