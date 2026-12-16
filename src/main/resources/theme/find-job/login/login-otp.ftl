<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('totp') showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("loginOtpTitle")}</h1>
    <p>${msg("loginOtpSubtitle")}</p>
  </div>

  <form id="kc-otp-login-form" class="auth-form" action="${url.loginAction}" method="post">
    <div class="auth-field">
      <label class="auth-label" for="totp">${msg("loginOtpOneTime")}</label>
      <input
        id="totp"
        class="auth-input auth-input--otp"
        name="totp"
        type="text"
        inputmode="numeric"
        autocomplete="one-time-code"
        placeholder="000000"
        maxlength="6"
        pattern="[0-9]{6}"
        autofocus
      />
      <p class="auth-note">${msg("loginOtpHint")}</p>
    </div>

    <#if messagesPerField.existsError('totp')>
      <div class="auth-alert" role="alert">
        ${kcSanitize(messagesPerField.getFirstError('totp'))?no_esc}
      </div>
    </#if>

    <div class="auth-actions">
      <button class="auth-btn auth-btn-primary" type="submit">${msg("doSubmit")}</button>
      <a class="auth-btn auth-btn-secondary" href="${url.loginUrl}">${msg("backToLogin")}</a>
    </div>
  </form>

  <script>
    document.addEventListener('DOMContentLoaded', function () {
      var totpInput = document.getElementById('totp');
      if (!totpInput) return;

      totpInput.focus();
      totpInput.addEventListener('input', function (e) {
        var value = e.target.value.replace(/\D/g, '').slice(0, 6);
        e.target.value = value;
        if (value.length === 6) {
          setTimeout(function () {
            e.target.closest('form').submit();
          }, 350);
        }
      });
    });
  </script>
</#if>
</@layout.registrationLayout>
