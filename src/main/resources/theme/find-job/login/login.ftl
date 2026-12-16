<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("loginAccountTitle")}</h1>
    <p>${msg("loginAccountSubtitle")}</p>
  </div>

  <form id="kc-form-login" class="auth-form" action="${url.loginAction}" method="post">
    <div class="auth-field">
      <label class="auth-label" for="username">${msg("username")}</label>
      <input
        id="username"
        class="auth-input"
        name="username"
        type="text"
        <#if usernameEditDisabled??>disabled</#if>
        placeholder="${msg("username")}"
        <#if login.username??>value="${(login.username!'')}"</#if>
        tabindex="1"
        autofocus
        autocomplete="username"
      />
    </div>

    <div class="auth-field">
      <div class="auth-label-row">
        <label class="auth-label" for="password">${msg("password")}</label>
        <#if realm.resetPasswordAllowed>
          <a class="auth-link" href="${url.loginResetCredentialsUrl}" tabindex="5">${msg("doForgotPassword")}</a>
        </#if>
      </div>
      <div class="password-field">
        <input
          id="password"
          class="auth-input"
          name="password"
          type="password"
          placeholder="${msg("password")}"
          tabindex="2"
          autocomplete="current-password"
        />
        <button type="button" class="password-toggle" id="togglePassword" aria-label="${msg("showPassword")}" tabindex="-1">
          <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.8" stroke="currentColor" aria-hidden="true">
            <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.477 0 8.268 2.943 9.542 7-1.274 4.057-5.065 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
            <circle cx="12" cy="12" r="3" />
          </svg>
        </button>
      </div>
    </div>

    <#if realm.rememberMe && !usernameEditDisabled??>
      <label class="auth-check" for="rememberMe">
        <input
          class="auth-checkbox"
          id="rememberMe"
          name="rememberMe"
          type="checkbox"
          tabindex="3"
          <#if login.rememberMe??>checked</#if>
        />
        <span>${msg("rememberMe")}</span>
      </label>
    </#if>

    <#if messagesPerField.existsError('username','password')>
      <div class="auth-alert" role="alert">
        ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
      </div>
    </#if>

    <div class="auth-actions">
      <button class="auth-btn auth-btn-primary" type="submit" name="login" id="kc-login" tabindex="4">
        ${msg("doLogIn")}
      </button>
    </div>

    <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
      <div class="auth-footer">
        <span>${msg("noAccount")} <a class="auth-link" href="${url.registrationUrl}" tabindex="6">${msg("doRegister")}</a></span>
      </div>
    </#if>
  </form>

  <script>
    document.addEventListener('DOMContentLoaded', function () {
      var usernameField = document.getElementById('username');
      var passwordField = document.getElementById('password');
      var loginButton = document.getElementById('kc-login');
      var toggle = document.getElementById('togglePassword');
      var eyeIcon = document.getElementById('eyeIcon');

      if (usernameField && passwordField) {
        if (usernameField.value.trim() === '') {
          usernameField.focus();
        } else {
          passwordField.focus();
        }

        usernameField.addEventListener('keydown', function (e) {
          if (e.key === 'Enter') {
            e.preventDefault();
            passwordField.focus();
          }
        });

        passwordField.addEventListener('keydown', function (e) {
          if (e.key === 'Enter' && loginButton) {
            e.preventDefault();
            loginButton.click();
          }
        });
      }

      if (toggle && passwordField && eyeIcon) {
        toggle.addEventListener('click', function () {
          var isHidden = passwordField.type === 'password';
          passwordField.type = isHidden ? 'text' : 'password';
          toggle.setAttribute('aria-label', isHidden ? '${msg("hidePassword")}' : '${msg("showPassword")}');
          if (isHidden) {
            eyeIcon.innerHTML = '<path stroke-linecap="round" stroke-linejoin="round" d="M3.98 8.223C2.789 9.715 2 11.772 2 12s3.582 7 10 7c1.924 0 3.676-.33 5.174-.904M21 21l-3.5-3.5M12 5c4.478 0 8.27 2.943 9.544 7-.468 1.49-1.182 2.815-2.081 3.921M15 12a3 3 0 11-6 0 3 3 0 016 0z" /><path stroke-linecap="round" stroke-linejoin="round" d="M3 3l18 18" />';
          } else {
            eyeIcon.innerHTML = '<path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.477 0 8.268 2.943 9.542 7-1.274 4.057-5.065 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" /><circle cx="12" cy="12" r="3" />';
          }
        });
      }
    });
  </script>
</#if>
</@layout.registrationLayout>
