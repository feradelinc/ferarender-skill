<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <layout>
      <xsl:for-each select="discovery[@kind='certificate']/paragraph">
        <xsl:choose>
          <xsl:when test="@role='court'">
            <p bold="{@bold}" align="center" after="120"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:when test="@role='plaintiff'">
            <p bold="{@bold}" align="center" after="100"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:when test="@role='case'">
            <p align="center" after="240"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:when test="@role='title'">
            <p bold="true" size="14" align="center" after="200"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:when test="@role='parties'">
            <p italic="true" align="center" after="180"><xsl:value-of select="."/></p>
          </xsl:when>
          <xsl:otherwise>
            <p bold="{@bold}" after="120"><xsl:value-of select="."/></p>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:for-each>
    </layout>
  </xsl:template>
</xsl:stylesheet>
