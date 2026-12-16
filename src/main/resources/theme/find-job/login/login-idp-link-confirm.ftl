<#import "template.ftl" as layout>
<@layout.registrationLayout showCover=false; section>
<#if section = "form">
  <div class="auth-intro">
    <h1>${msg("confirmLinkIdpTitle")}</h1>
    <p>${message.summary}</p>
  </div>

  <form class="auth-form" action="${url.loginAction}" method="post">
    <div class="auth-actions">
      <button class="auth-btn auth-btn-secondary" type="submit" name="submitAction" value="updateProfile">
        ${msg("confirmLinkIdpReviewProfile")}
      </button>
      <button class="auth-btn auth-btn-primary" type="submit" name="submitAction" value="linkAccount">
        ${msg("confirmLinkIdpContinue", idpDisplayName)}
      </button>
    </div>
  </form>
</#if>
</@layout.registrationLayout>
