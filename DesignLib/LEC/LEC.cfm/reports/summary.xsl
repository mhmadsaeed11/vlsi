<?xml version="1.0"?>
<xsl:stylesheet version="1.0"  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:strip-space elements="*"/>

<!-- limit: the truncation limit -->
<xsl:variable name="limit" select="80"/>

<!-- t: Total number of characters in the set -->
<xsl:variable name="t" select="string-length(normalize-space(//body))"/>

<xsl:template match="*" mode="truncate">
  <xsl:variable name="preceding-strings">
    <xsl:copy-of select="preceding::text()[ancestor::body]"/>
  </xsl:variable>

  <!-- p: number of characters up to the current node -->
  <xsl:variable name="p" select="string-length(normalize-space($preceding-strings))"/>

  <xsl:if test="$p &lt; $limit">
    <xsl:element name="{name()}">
      <xsl:apply-templates select="@*" mode="truncate"/>
      <xsl:apply-templates mode="truncate"/>
    </xsl:element>
  </xsl:if>
</xsl:template>

<xsl:template match="text()" mode="truncate">
  <xsl:variable name="preceding-strings">
    <xsl:copy-of select="preceding::text()[ancestor::body]"/>
  </xsl:variable>

  <!-- p: number of characters up to the current node -->
  <xsl:variable name="p" select="string-length(normalize-space($preceding-strings))"/>

  <!-- c: number of characters including current node -->
  <xsl:variable name="c" select="$p + string-length(.)"/>

  <xsl:choose>
    <xsl:when test="$limit &lt;= $c">
      <xsl:value-of select="substring(., 1, ($limit - $p))"/>
      <xsl:text>&#8230;</xsl:text>
    </xsl:when>
    <xsl:otherwise>
      <xsl:value-of select="."/>
    </xsl:otherwise>
  </xsl:choose>
</xsl:template>

<xsl:template match="@*" mode="truncate">
  <xsl:attribute name="{name(.)}"><xsl:value-of select="."/></xsl:attribute>
</xsl:template>
<xsl:template match="/">
  <html>
  <body>
    <font size="4">Overall result and status of verification LEC:</font>
    <table border="2">
      <tr>
        <th>Result</th>
        <th>Status</th>
        <th>Root</th>
      </tr>
      <tr>
        <td><xsl:value-of select="summary/csum/row/result"/></td>
        <td><xsl:value-of select="summary/csum/row/status"/></td>
        <td><xsl:value-of select="summary/csum/row/root"/></td>
      </tr>
    </table>
<p/>
    <font size="4">Lec Runs Usages</font>
    <table border="2">
      <tr><th>Run</th><th>CPU</th><th>Memory</th><th>Status</th><th>Dofile</th><th>Methods</th><th>Pid</th><th>module_pair_num</th><th>completed</th><th>eq</th><th>abort</th><th>noneq</th></tr>
      <xsl:for-each select="summary/usage/row">
      <tr>
        <th><xsl:value-of select="runindex"/></th>
        <td><xsl:value-of select="CPU"/></td>
        <td><xsl:value-of select="Memory"/></td>
        <td><xsl:value-of select="Status"/></td>
        <td><xsl:value-of select="Dofile"/></td>
        <td><xsl:value-of select="Methods"/></td>
        <td><xsl:value-of select="Pid"/></td>
        <td><xsl:value-of select="module_pair_num"/></td>
        <td><xsl:value-of select="completed"/></td>
        <td><xsl:value-of select="eq"/></td>
        <td><xsl:value-of select="abort"/></td>
        <td><xsl:value-of select="noneq"/></td>
      </tr>
      </xsl:for-each>
    </table>
<p/>
    <font size="4">Details about modules in the design:</font>
    <table border="2">
      <tr>
        <th rowspan="2">Module</th>
        <th colspan="2"><a href="../Run.1/Log">Run 1</a></th>
      </tr>
      <tr>
        <th>Method</th>
        <th>Result</th>
      </tr>
      <xsl:for-each select="summary/compare/stask">
      <tr>
        <td><xsl:apply-templates select="task" mode="truncate"/></td>
        <xsl:choose>
          <xsl:when test="run1/use=1">
            <td bgcolor="#87f717"><xsl:value-of select="run1/method"/></td>
            <td bgcolor="#87f717"><xsl:value-of select="run1/result"/></td>
          </xsl:when>
          <xsl:when test="run1/use=2">
            <td bgcolor="#FDD017"><xsl:value-of select="run1/method"/></td>
            <td bgcolor="#FDD017"><xsl:value-of select="run1/result"/></td>
          </xsl:when>
          <xsl:when test="run1/use=3">
            <td bgcolor="#F62817"><xsl:value-of select="run1/method"/></td>
            <td bgcolor="#F62817"><xsl:value-of select="run1/result"/></td>
          </xsl:when>
          <xsl:otherwise>
            <td><xsl:value-of select="run1/method"/></td>
            <td><xsl:value-of select="run1/result"/></td>
          </xsl:otherwise>
        </xsl:choose>
      </tr>
      </xsl:for-each>
    </table>
  </body>
  </html>
</xsl:template>
</xsl:stylesheet>
