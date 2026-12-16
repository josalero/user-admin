<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('totp','totpSecret') showCover=false cardClass="auth-card--wide"; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("loginTotpTitle")}</h1>
    <p>${msg("loginTotpSubtitle")}</p>
  </div>

  <div class="auth-steps">
    <div class="auth-step auth-alert--info">
      <h3>${msg("loginTotpStep1Title")}</h3>
      <p>${msg("loginTotpStep1Body")}</p>
      <ul>
        <li>Google Authenticator</li>
        <li>Microsoft Authenticator</li>
        <li>Authy</li>
        <li>Any TOTP-compatible app</li>
      </ul>
    </div>

    <div class="auth-step">
      <h3>${msg("loginTotpStep2Title")}</h3>
      <p>${msg("loginTotpStep2Body")}</p>
      <div class="auth-qr">
        <img src="data:image/png;base64, ${totp.totpSecretQrCode}" alt="${msg("loginTotpQrAlt")}" />
      </div>
    </div>

    <div class="auth-step">
      <h3>${msg("loginTotpManualTitle")}</h3>
      <p>${msg("loginTotpManualBody")}</p>
      <code class="auth-secret" id="totp-secret">${totp.totpSecretEncoded}</code>
      <button type="button" class="auth-link" id="copy-totp-secret" style="margin-top:0.5rem">${msg("copyToClipboard")}</button>
    </div>
  </div>

  <form id="kc-totp-settings-form" class="auth-form" action="${url.loginAction}" method="post" style="margin-top:0.5rem">
    <input type="hidden" id="totpSecret" name="totpSecret" value="${totp.totpSecret}" />
    <#if mode??>
      <input type="hidden" id="mode" name="mode" value="${mode}" />
    </#if>

    <div class="auth-field">
      <label class="auth-label" for="totp">${msg("loginTotpStep3Title")}</label>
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
        required
        autofocus
      />
      <p class="auth-note">${msg("loginTotpStep3Body")}</p>
    </div>

    <#if messagesPerField.existsError('totp','totpSecret')>
      <div class="auth-alert" role="alert">
        ${kcSanitize(messagesPerField.getFirstError('totp','totpSecret'))?no_esc}
      </div>
    </#if>

    <div class="auth-actions <#if url.loginRestartFlowUrl??>auth-actions--row</#if>">
      <button class="auth-btn auth-btn-primary" type="submit">${msg("doSubmit")}</button>
      <#if url.loginRestartFlowUrl??>
        <a class="auth-btn auth-btn-secondary" href="${url.loginRestartFlowUrl}">${msg("doCancel")}</a>
      </#if>
    </div>
  </form>

  <script>
    document.addEventListener('DOMContentLoaded', function () {
      var totpInput = document.getElementById('totp');
      if (totpInput) {
        totpInput.addEventListener('input', function (e) {
          e.target.value = e.target.value.replace(/\D/g, '').slice(0, 6);
        });
      }

      var copyBtn = document.getElementById('copy-totp-secret');
      var secretEl = document.getElementById('totp-secret');
      if (copyBtn && secretEl) {
        copyBtn.addEventListener('click', function () {
          var text = secretEl.textContent || '';
          var original = copyBtn.textContent;
          var done = function () {
            copyBtn.textContent = '${msg("copied")}';
            setTimeout(function () { copyBtn.textContent = original; }, 1800);
          };
          if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(text).then(done);
          } else {
            var area = document.createElement('textarea');
            area.value = text;
            document.body.appendChild(area);
            area.select();
            document.execCommand('copy');
            document.body.removeChild(area);
            done();
          }
        });
      }
    });
  </script>
</#if>
</@layout.registrationLayout>
