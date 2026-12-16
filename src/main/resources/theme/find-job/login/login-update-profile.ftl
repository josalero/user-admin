<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','email','firstName','lastName') showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("loginProfileTitle")}</h1>
    <p>${msg("loginProfileSubtitle")}</p>
  </div>

  <form id="kc-update-profile-form" class="auth-form" action="${url.loginAction}" method="post">
    <div class="auth-field">
      <label class="auth-label" for="username">${msg("username")}</label>
      <input
        id="username"
        class="auth-input"
        name="username"
        type="text"
        value="${(user.username!'')}"
        <#if !user.editUsernameAllowed>readonly</#if>
        autocomplete="username"
      />
      <#if messagesPerField.existsError('username')>
        <div class="auth-alert" role="alert">${kcSanitize(messagesPerField.get('username'))?no_esc}</div>
      </#if>
    </div>

    <div class="auth-field">
      <label class="auth-label" for="email">${msg("email")}</label>
      <input
        id="email"
        class="auth-input"
        name="email"
        type="email"
        value="${(user.email!'')}"
        <#if !user.editEmailAllowed>readonly</#if>
        autocomplete="email"
      />
      <#if messagesPerField.existsError('email')>
        <div class="auth-alert" role="alert">${kcSanitize(messagesPerField.get('email'))?no_esc}</div>
      </#if>
    </div>

    <div class="auth-field">
      <label class="auth-label" for="firstName">${msg("firstName")}</label>
      <input
        id="firstName"
        class="auth-input"
        name="firstName"
        type="text"
        value="${(user.firstName!'')}"
        autocomplete="given-name"
      />
      <#if messagesPerField.existsError('firstName')>
        <div class="auth-alert" role="alert">${kcSanitize(messagesPerField.get('firstName'))?no_esc}</div>
      </#if>
    </div>

    <div class="auth-field">
      <label class="auth-label" for="lastName">${msg("lastName")}</label>
      <input
        id="lastName"
        class="auth-input"
        name="lastName"
        type="text"
        value="${(user.lastName!'')}"
        autocomplete="family-name"
      />
      <#if messagesPerField.existsError('lastName')>
        <div class="auth-alert" role="alert">${kcSanitize(messagesPerField.get('lastName'))?no_esc}</div>
      </#if>
    </div>

    <div class="auth-actions <#if isAppInitiatedAction??>auth-actions--row</#if>">
      <button class="auth-btn auth-btn-primary" type="submit" name="login" id="kc-submit">${msg("doSubmit")}</button>
      <#if isAppInitiatedAction??>
        <button class="auth-btn auth-btn-secondary" type="submit" name="cancel-aia">${msg("doCancel")}</button>
      </#if>
    </div>
  </form>
</#if>
</@layout.registrationLayout>
