# Discovery Settings layouts

Read `assets/KIND.xsl` and `assets/KIND/DOCUMENT.xml`. Match the kind exactly.

| Report | KIND | DOCUMENT | Distinct content |
|---|---|---|---|
| Interrogatories | interrogatories | outgoing, response, follow-up | Answer, oath and verification in applicable Virginia responses |
| Requests for production | production | outgoing, response, follow-up | Optional definitions and blank prompts in outgoing FULL layouts. Preserve actual responses, objections and withholding in response documents. |
| Requests for admission | admissions | outgoing, response, follow-up | Answer and profile-specific signature |
| Subpoena preparation worksheet | subpoena | outgoing, follow-up | District worksheet with recorded authority, no incoming response |

An XML fixture is the ordered presentation data from Discovery, separate from the customer API JSON. The root is `discovery` with `kind` and `documentType`. Each `paragraph` has literal text, `role`, `bold` (true or false) and sometimes a string `number`, e.g. 2(a). Preserve whitespace, newlines, empty responses, repeated roles and all paragraph order. A paragraph stylesheet emits an intermediate `layout` with one `p` per paragraph plus optional fixed text. Discovery turns those into Word paragraphs and sends a literal package to Render. Do not upload the intermediate XML as a stored Render template.

## Populated outgoing RFAs

Check [the expanded example](../assets/admissions/outgoing-set-defaults.xml) as well as the original starter. The form assembles values into these ordered rows under `/discovery/paragraph`. The outgoing FULL sample contains fictional counsel and service details. Paragraph previews use the original placeholders.

| Role | What the form supplies |
| --- | --- |
| `plaintiff`, `case`, `defendant` | One caption row apiece. The party rows include the role and the case row includes the docket label. |
| `title` | One title, generated from serving side, ordinal, type and receiving side unless overridden. |
| `parties` | Repeated opening, headings, definitions and instructions for Virginia circuit admissions. Preserve `@bold` and avoid duplicating this text. |
| `requestLabel`, `request` | A pair for each request. The label contains the supplied number. |
| `signature` | Repeated closing, party, optional capacity, multiline signer information and final signature. |
| `certificate` | Heading, service statement and recipient block. Honor line breaks and supplied emphasis. |

Attorney, firm, bar number, address, phone and email appear as text in the signature and recipient blocks. Blank optional contact lines drop out. Missing signer, method or date may appear as underscores. Self-represented parties use their own names. Updated exports supply a calculated `/discovery/@shortCaption`. For older exports, confirm the desired calculation with the user before using a fallback. Keep full names in the caption table.

## FULL XML uploads

Use this option when Settings → Rendering explicitly accepts FULL XML. Choose the [outgoing RFA](../assets/full/admissions.xml) or [outgoing RPD](../assets/full/production.xml) starter and keep its package structure, namespaces, XSLT guard, selectors and matching internal relationships. Upload the file rooted at `root`. A file rooted at `discovery` is sample input only.

Discovery supports a restricted set of inline XSLT for Word. Use the example's role filters, value selectors, line splitting, conditional formatting and loops. Keep every reviewed paragraph and its text in order. The case caption may split into the example's table. Prefer fixed Word styles, page fields, widths, spacing and font names. Keep the file within 64 KiB. Avoid custom XPath, external links, includes, macros, additional parts and dynamic attribute expressions. See [Word package authoring](word-package.md).

Both FULL starters are outgoing only. Choose a compatible layout for responses or follow-ups. If FULL upload is unavailable, use a paragraph stylesheet for that version or deliver the FULL package separately for a compatible service.

## Outgoing RPD definitions and prompts

Use [production.xml](../assets/full/production.xml) with the [outgoing RPD fixture](../assets/production/outgoing.xml). The document guard must match `discovery[@kind='production' and @documentType='outgoing']`. Upload the FULL file under **Settings → Rendering → RPDs**. The paragraph stylesheet does not support this insertion.

1. Preserve every supplied opening paragraph. Immediately after the last `parties` row, emit the following literal paragraphs once as direct children of `w:body`, outside all loops and conditions.
   ```xml
   <w:p><w:r><w:t>Definitions</w:t></w:r></w:p>
   <w:p><w:r><w:t>1.</w:t><w:tab/><w:t>“Inventory” means the list of supplies held at the example warehouse.</w:t></w:r></w:p>
   <w:p><w:r><w:t>Requests</w:t></w:r></w:p>
   ```
   Keep both headings exactly as shown. Use one or more consecutive definitions starting at 1. Each entry needs a decimal number, period, one Word tab and nonempty fixed text. Keep each in one paragraph without extra tabs, manual breaks, fields or XSLT. Use reviewed terms. Flag missing dates or names and use blanks when requested.
2. Follow `Requests` with the [request loop](word-package.md#loop-over-the-requests). Each iteration emits the original label, the complete request with its line breaks, then exactly one separate paragraph containing only `Response:`. Keep this prompt outside the inner line loop. Leave writing space with paragraph spacing. Never add an answer, underscores or extra blank paragraphs to the prompt.
3. Preserve the remaining signature, certificate and internal rows in order. For a plain outgoing RPD, omit the entire block from `Definitions` through `Requests` and omit the prompts. For responses and follow-ups, use the matching data and layout.

If Discovery reports “Keep every reviewed paragraph, request label and line break in order”, check the guard, block placement, numbering and prompt count as well as the supplied rows. For zero requests, keep the block and emit no prompts. The bundled two-request fixture should yield two prompts. If the unchanged starter fails, check whether that release supports outgoing RPD definitions before changing reviewed text.

## Paragraph stylesheet uploads

The paragraph compiler takes the paragraph text from an inline `xsl:value-of select="."` and applies the supported style attributes. It rejects alternate XPath, raw Word elements and font-family attributes. This constraint is local to the upload compiler. For a standalone FeraRender template see [inline Word XSLT](word-package.md).

Keep the XSLT 1.0 structure, output and kind selector from the starter. Only add or edit distinct `xsl:when` branches with tests of the form `@role='title'`. Each branch and the mandatory fallback contains exactly one `p` wrapping `<xsl:value-of select="."/>`. Keep at least one branch. Fixed `p` siblings before or after the loop may contain up to 500 plain characters each. No other markup or XPath. UTF-8 .xsl or .xslt up to 65,536 bytes and 160 elements.

Supported roles are draft, jurisdiction, court, plaintiff, case, defendant, authority, title, parties, worksheet, requestLabel, request, answerLabel, response, objection, withholding, signature, verification, certificate, internal, source and notes. Manual courts can omit jurisdiction and profile-specific signature or verification. Internal notes must remain clearly marked.

Optional p attributes are bold (true, false or {@bold} on dynamic rows), italic (true or false), align (left, center, right or both), size (8–36 whole points), color (six hex digits without #) and after (0–999 twips, 20 per point). Example for a title:

```xml
<xsl:when test="@role='title'">
  <p bold="true" align="center" size="14" color="17365D" after="160"><xsl:value-of select="."/></p>
</xsl:when>
```

The firm administrator uses Settings → Rendering in versions with this section. A paragraph layout covers all documents of the chosen kind. New reviews pin the version. Request wording is separate under Settings → New requests. [Download defaults](https://help.feradel.com/feradiscovery-default-templates/).
