<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/1999/xhtml">

    <xsl:output method="xml" indent="yes" encoding="UTF-8" />

    <xsl:template match="/Reports">
        <html>
        <head>
        <meta http-equiv="cache-control" content="no-cache" />
        <meta http-equiv="content-type" content="text/html; charset=utf-8" />
        <meta http-equiv="pragma" content="no-cache" />
        <meta http-equiv="content-language" content="en-us" />
        <style>
div.block {
    margin-left: 1em;
    font-size: 0.85em;
}
div.section {
    font-weight: bold; font-size: 1.1em; border-bottom: 1px solid grey;
    margin: 1em 0 0.5em 0;
}

table { border-collapse: collapse; box-shadow: 3px 3px 3px #888888; }
table,tr,th,td { font-size: inherit; }
thead td, thead th { 
padding: 0.1em 0.25em 0.1em 0.25em; border-bottom: 1px solid #888; 
}
tbody tr:first-child td { border-top: 2px solid #888; }
tr:hover td { background-color: #f0f0f8; }
tbody td, tbody th { border-bottom: 1px solid #eee; }
tbody td { padding: 0.1em 0.5em 0.05em 0.5em }
tr.section td { font-weight: bold;
    border-bottom: 1px solid black;
    font-size: 1.1em;
    background-color: #f8f8f8;
}
.bg_red {
    background: #ff3019;
    background: -moz-linear-gradient(top, #ff3019 0%, #cf0404 100%);
    background: -webkit-linear-gradient(top, #ff3019 0%,#cf0404 100%);
    background: -o-linear-gradient(top, #ff3019 0%,#cf0404 100%);
    background: -ms-linear-gradient(top, #ff3019 0%,#cf0404 100%);
    background: linear-gradient(top, #ff3019 0%,#cf0404 100%);
    color: #ffffff;
    filter: progid:DXImageTransform.Microsoft.gradient(
            startColorstr='#ff3019', endColorstr='#cf0404',GradientType=0 );
}
        </style>
        <link rel='stylesheet' href='/wi.css' type='text/css' />
        <title>RTL rule categorization report</title>
        <script language='javascript'>
        function reformat() {
          <xsl:if test="@rules_htm != ''">
          if (/^file:\/\//.test(window.location.href)) {
            try {
              var e = document.getElementsByTagName('a');
              if (e) {
                for ( var i = 0; e.length > i; i++) {
                  e[i].href = 'file://<xsl:value-of select="@rules_htm" />#' + e[i].title; 
                }
              }
            }
            catch (e) {}
          }
          </xsl:if>
        }
        </script>
        </head><body onload='javascript:reformat();'>
        <xsl:apply-templates select="Design" />
        </body>
        </html>
    </xsl:template>

    <xsl:template match="Design">
        <div class="block">
        <div class="section">RTL rule categorized report of <xsl:value-of select="@type" /></div>
        <xsl:apply-templates select="Category" />
        </div>
    </xsl:template>

    <xsl:template match="Category">
        <div class="block">
        <div class="section">Category: <xsl:value-of select="@title" /></div>
        <table style="border-collapse:collapse" border="2" cellpadding="2">
        <tr style="background:#E0E0E0"><th>Rule</th><th>Severity</th><th colspan="2">Description</th></tr>
        <xsl:apply-templates select="Rule" />
        </table>
        </div>
    </xsl:template>

    <xsl:template match="Rule">
        <tr class="bg_red">
            <th><a title="{@name}"><xsl:value-of select="@name" /></a></th>
            <th><xsl:value-of select="@severity" /></th>
            <th colspan="2"><xsl:value-of select="@desc" /></th>
        </tr>
        <tr style="background:#E0E0E0">
        <th> </th><th>Module</th><th>Object</th><th>Location</th>
        </tr>
        <xsl:apply-templates select="Occurrence" />
    </xsl:template>

    <xsl:template match="Occurrence">
        <tr>
            <td> </td>
            <td><xsl:value-of select="module" /></td>
            <td><xsl:value-of select="object" /></td>
            <td><xsl:value-of select="location" /></td>
        </tr>
    </xsl:template>

</xsl:stylesheet>
