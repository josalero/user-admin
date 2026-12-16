<#import "template.ftl" as layout>
<@layout.registrationLayout showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("logoutConfirmTitle")}</h1>
    <p>${msg("logoutConfirmHeader")}</p>
  </div>

  <form class="auth-form" action="${url.logoutConfirmAction}" method="post">
    <input type="hidden" name="session_code" value="${logoutConfirm.code}" />
    <div class="auth-actions <#if !logoutConfirm.skipLink && (client.baseUrl)?has_content>auth-actions--row</#if>">
      <button class="auth-btn auth-btn-primary" type="submit" name="confirmLogout" id="kc-logout">
        ${msg("doLogout")}
      </button>
      <#if !logoutConfirm.skipLink && (client.baseUrl)?has_content>
        <a class="auth-btn auth-btn-secondary" href="${client.baseUrl}">${kcSanitize(msg("backToApplication"))?no_esc}</a>
      </#if>
    </div>
  </form>
</#if>
</@layout.registrationLayout>
