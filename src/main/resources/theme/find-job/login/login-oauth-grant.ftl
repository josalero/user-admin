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
<@layout.registrationLayout; section>
<div id="root">
    <div class="flex min-h-screen flex-col justify-center px-6 py-12 lg:px-8">
        <div class="max-w-md w-full m-auto bg-white p-8 rounded-lg shadow-[0_0_0_1px_rgba(0,0,0,0.1),0_4px_12px_rgba(0,0,0,0.15)]">
            <img
                class="mx-auto h-14 w-auto"
                src="${url.resourcesPath}/img/logo.png"
                alt="ITJobOpportunities"
            />
            <h1 class="mt-4 text-center text-2xl font-bold tracking-tight text-gray-900">
                Allow ${appLabel()} to use your ATS account
            </h1>
            <p class="mt-3 text-center text-sm text-gray-600">
                You stay signed in as your recruiter. The app only sees the company you belong to.
            </p>

            <#if oauth.clientScopesRequested?? && (oauth.clientScopesRequested?size > 0)>
                <ul class="mt-8 space-y-3" aria-label="Requested permissions">
                    <#list oauth.clientScopesRequested as clientScope>
                        <li class="rounded-md bg-gray-50 px-4 py-3 text-sm text-gray-900 ring-1 ring-inset ring-gray-200">
                            ${permissionLabel(clientScope.consentScreenText)}
                        </li>
                    </#list>
                </ul>
            </#if>

            <form action="${url.oauthAction}" method="post" class="mt-8 space-y-3">
                <input type="hidden" name="code" value="${oauth.code}">
                <button
                    type="submit"
                    name="accept"
                    id="kc-login"
                    class="flex w-full justify-center rounded-md bg-blue-600 px-3 py-2 text-sm font-semibold text-white shadow-sm hover:bg-blue-500 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-600"
                >
                    Allow
                </button>
                <button
                    type="submit"
                    name="cancel"
                    id="kc-cancel"
                    class="flex w-full justify-center rounded-md bg-white px-3 py-2 text-sm font-semibold text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-600"
                >
                    Don't allow
                </button>
            </form>
        </div>
    </div>
</div>
<style>
    body {
        background-color: #f9fafb;
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell', sans-serif;
    }
</style>
</@layout.registrationLayout>
