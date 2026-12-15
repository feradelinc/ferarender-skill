# Inline XSLT in a FeraRender Word package

Use [the FULL / DOC template](../assets/full/admissions.xml) with the [populated outgoing example](../assets/admissions/outgoing-set-defaults.xml) or [original fixture](../assets/admissions/outgoing.xml). The template and data are separate XML documents. For outgoing requests for production with definitions, use the [RPD template](../assets/full/production.xml) with [RPD input](../assets/production/outgoing.xml). For Discovery Set certificates, use the [certificate loop](#certificate-loops) and the matching starter.

## Bind values where Word displays them

In the package, set `transform="true"` on each dynamic file. FeraRender runs each file’s stylesheet independently against the original input. The XSLT supplies text and WordprocessingML supplies structure. Keep markup as literal result elements. A string containing XML is escaped as text by `xsl:value-of`.

- **Caption table.** Inside a `w:tbl/w:tr`, place the value directly in a cell. The example matches `/` and places each party and the docket once. For RFA and RPD layouts, verify all three caption rows. Certificates supply two rows. Flag missing caption data before rendering.
- **Font.** Use `w:rFonts` in the Normal style or a run. Use a fixed font for a Discovery upload. Set `w:hAnsi` consistently. The sample uses Times New Roman and 24 half-points.
- **Running footer.** Give `word/footer1.xml` its own transformation and bind the caption inside `w:ftr`. Use a Word PAGE field for pagination. Add the footer content type, the footer relationship in `word/_rels/document.xml.rels` and a matching `w:footerReference` in `w:sectPr`. Bind `/discovery/@shortCaption` inline. For older datasets the example removes the role and takes the last word of each name. Confirm this rule first and flag organizations, suffixes and multiword names for review.

```xml
<w:tc><w:p><w:r><w:t xml:space="preserve"><xsl:value-of
  select="discovery/paragraph[@role='plaintiff'][1]"/></w:t></w:r></w:p></w:tc>
```

In a footer template matching `/`, evaluate paths from the document root. Variables in the main document stylesheet are out of scope here.

```xml
<w:ftr><w:p>
  <w:r><w:t xml:space="preserve"><xsl:value-of
    select="discovery/@shortCaption"/>   Page </w:t></w:r>
  <w:fldSimple w:instr="PAGE"><w:r><w:t>1</w:t></w:r></w:fldSimple>
</w:p></w:ftr>
```

## Certificate loops

Use the [general FULL certificate](../assets/full/certificate-general.xml) with the [certificate dataset](../assets/certificate/certificate.xml). Keep the guard `not(discovery[@kind='certificate' and @documentType='certificate'])` and its terminating message. In the document body a single loop can render every paragraph in source order.

```xml
<xsl:for-each select="discovery/paragraph">
  <w:p><w:r>
    <w:rPr><xsl:if test="@bold='true'"><w:b/></xsl:if></w:rPr>
    <xsl:for-each select="tokenize(string(.), '&#10;')">
      <xsl:if test="position() gt 1"><w:br/></xsl:if>
      <w:t xml:space="preserve"><xsl:value-of select="."/></w:t>
    </xsl:for-each>
  </w:r></w:p>
</xsl:for-each>
```

For the [Virginia example](../assets/full/certificate-virginia.xml), the optional court and the two caption cells have their own loops. The remaining loop selects `discovery/paragraph[@role=('title','parties','certificate','request','signature')]`. This keeps the certification statement before the numbered titles and the recorded delivery information after them. Keep the inner line loop in the caption and contact blocks. Never group all `certificate` rows together or add a second document number.

Check the [field mapping](discovery.md#discovery-set-certificates) against the sample. Expect two document titles, service by the respondent, the petitioner’s contact block and the respondent’s signature block. Test one and many titles, a missing court or contact block, self-representation and the opposite serving direction. In the Virginia footer, use the supplied short caption and Word PAGE and NUMPAGES fields.

## Loop over the requests

For outgoing admissions or plain outgoing RPDs, insert this block inside `w:body` when the template matches `/`. The label is the immediately preceding paragraph. Each request may contain several lines. Retain the original label, including any subpart such as `2(a)`. Exclude both roles from other loops. Keep the opening before the loop and signatures and service after it.

```xml
<xsl:for-each select="discovery/paragraph[@role='request']">
  <w:p><w:pPr><w:keepNext/></w:pPr><w:r><w:rPr><w:b/></w:rPr>
    <w:t xml:space="preserve"><xsl:value-of select="preceding-sibling::paragraph[1][@role='requestLabel']"/></w:t>
  </w:r></w:p>
  <w:p><w:r>
    <xsl:for-each select="tokenize(string(.), '&#10;')">
      <xsl:if test="position() gt 1"><w:br/></xsl:if>
      <w:t xml:space="preserve"><xsl:value-of select="."/></w:t>
    </xsl:for-each>
  </w:r></w:p>
</xsl:for-each>
```

For [outgoing RPDs with definitions](discovery.md#outgoing-rpd-definitions-and-prompts), keep the numbered definitions and both headings before the outer loop. Insert this paragraph immediately after the request paragraph, just before the **outer** `</xsl:for-each>`. It runs once per request, even for a multiline item.

```xml
<w:p><w:pPr><w:spacing w:after="360"/></w:pPr>
  <w:r><w:rPr><w:b/></w:rPr><w:t>Response:</w:t></w:r>
</w:p>
```

Check zero, one and many requests. Expect exactly one label and one item per pair, in input order. Report missing or mismatched pairs. For data with answers or objections interleaved, preserve the entire sequence with the matching starter.

## Check the result

Use an authorized online FeraRender preview when available. The example uses XPath 2.0 functions. Verify the table cells, footer relationship, field, fonts and multiline contacts in the DOCX. Check in Word that the footer repeats and page numbers advance. Exercise missing data and XML-sensitive characters. For Discovery uploads separately check the [Settings compiler contract](discovery.md) against the target release.
