<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <layout>
      <!-- Optional fixed paragraphs go above or below the loop. -->
      <xsl:for-each select="discovery[@kind='interrogatories']/paragraph">
        <xsl:choose>
          <xsl:when test="@role='title'">
            <p bold="true"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:when test="@role='requestLabel'">
            <p bold="true"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:otherwise>
            <p bold="{@bold}"><xsl:value-of select="."/></p>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:for-each>
    </layout>
  </xsl:template>
</xsl:stylesheet>
