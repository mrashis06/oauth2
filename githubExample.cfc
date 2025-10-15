<cfcomponent displayname="GitHub OAuth Provider"
    hint="Example provider for GitHub OAuth2 authorization"
    output="false"
    extends="oauth2">

    <!---
        This is a sample provider for GitHub OAuth2.
        It demonstrates how to define endpoints and get access tokens.
        Created by Ashis Kumar Rai for Hacktoberfest.
    --->

    <cfset variables.authorizationUrl = "https://github.com/login/oauth/authorize">
    <cfset variables.tokenUrl = "https://github.com/login/oauth/access_token">
    <cfset variables.apiBaseUrl = "https://api.github.com/">

    <!--- Get authorization URL for the user to visit --->
    <cffunction name="getAuthorizationUrl" access="public" returntype="string" hint="Returns the authorization URL for GitHub OAuth">
        <cfargument name="clientId" required="true" type="string">
        <cfargument name="redirectUri" required="true" type="string">
        <cfargument name="scope" required="false" default="read:user">
        <cfargument name="state" required="false" default="xyz123">

        <cfset var url = variables.authorizationUrl & "?client_id=" & arguments.clientId
            & "&redirect_uri=" & URLEncodedFormat(arguments.redirectUri)
            & "&scope=" & URLEncodedFormat(arguments.scope)
            & "&state=" & arguments.state>

        <cfreturn url>
    </cffunction>

    <!--- Exchange authorization code for access token --->
    <cffunction name="getAccessToken" access="public" returntype="struct" hint="Exchange the code for an access token">
        <cfargument name="clientId" required="true" type="string">
        <cfargument name="clientSecret" required="true" type="string">
        <cfargument name="code" required="true" type="string">
        <cfargument name="redirectUri" required="true" type="string">

        <cfhttp url="#variables.tokenUrl#" method="POST" result="res">
            <cfhttpparam type="formfield" name="client_id" value="#arguments.clientId#">
            <cfhttpparam type="formfield" name="client_secret" value="#arguments.clientSecret#">
            <cfhttpparam type="formfield" name="code" value="#arguments.code#">
            <cfhttpparam type="formfield" name="redirect_uri" value="#arguments.redirectUri#">
        </cfhttp>

        <cfset var tokenResponse = {}>

        <cfif res.statusCode EQ "200 OK">
            <cfset tokenResponse = DeserializeJSON(res.fileContent)>
        <cfelse>
            <cfset tokenResponse = { "error" = "Request failed", "status" = res.statusCode }>
        </cfif>

        <cfreturn tokenResponse>
    </cffunction>

</cfcomponent>
