<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=true showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("updatePasswordTitle")}</h1>
    <p>${msg("updatePasswordSubtitle")}</p>
  </div>

  <form id="kc-passwd-update-form" class="auth-form" action="${url.loginAction}" method="post">
    <input type="email" id="username" name="username" value="${username}" autocomplete="username" readonly style="display:none;" />
    <input type="password" id="password" name="password" autocomplete="current-password" style="display:none;" />

    <div class="auth-field">
      <label class="auth-label" for="password-new">${msg("passwordNew")}</label>
      <div class="password-field">
        <input
          id="password-new"
          class="auth-input"
          name="password-new"
          type="password"
          autocomplete="new-password"
          required
          autofocus
          placeholder="${msg("passwordNew")}"
        />
      </div>
    </div>

    <div class="auth-field">
      <label class="auth-label" for="password-confirm">${msg("passwordConfirm")}</label>
      <div class="password-field">
        <input
          id="password-confirm"
          class="auth-input"
          name="password-confirm"
          type="password"
          autocomplete="new-password"
          required
          placeholder="${msg("passwordConfirm")}"
        />
      </div>
    </div>

    <#if messagesPerField.existsError('password-confirm','password')>
      <div class="auth-alert" role="alert">
        ${kcSanitize(messagesPerField.getFirstError('password-confirm','password'))?no_esc}
      </div>
    </#if>

    <div class="auth-actions">
      <button class="auth-btn auth-btn-primary" type="submit">${msg("doSubmit")}</button>
    </div>
  </form>
</#if>
</@layout.registrationLayout>
