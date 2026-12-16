<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=true displayMessage=!messagesPerField.existsError('username') showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("emailForgotTitle")}</h1>
    <p>${msg("emailInstruction")}</p>
  </div>

  <form id="kc-reset-password-form" class="auth-form" action="${url.loginAction}" method="post">
    <div class="auth-field">
      <label class="auth-label" for="username">${msg("username")}</label>
      <input
        id="username"
        class="auth-input"
        name="username"
        type="text"
        autofocus
        autocomplete="username"
        placeholder="${msg("username")}"
        value="${(auth.attemptedUsername!'')}"
      />
    </div>

    <#if messagesPerField.existsError('username')>
      <div class="auth-alert" role="alert">
        ${kcSanitize(messagesPerField.get('username'))?no_esc}
      </div>
    </#if>

    <div class="auth-actions">
      <button class="auth-btn auth-btn-primary" type="submit">${msg("doSubmit")}</button>
      <a class="auth-btn auth-btn-secondary" href="${url.loginUrl}">${msg("backToLogin")}</a>
    </div>
  </form>
</#if>
</@layout.registrationLayout>
