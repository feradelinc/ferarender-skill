# Discovery Settings layouts

For shared dataset or template changes, use the [Help and downloads checklist](discovery-release.md) to update every affected copy and verify the release.

Read the input in `assets/KIND/DOCUMENT.xml`. For FULL layouts choose the matching starter from `assets/full/`. For paragraph stylesheets use `assets/KIND.xsl`. Match the kind and document type exactly.

| Report | KIND | DOCUMENT | Distinct content |
|---|---|---|---|
| Interrogatories | interrogatories | outgoing, response, follow-up | Answer, oath and verification in applicable Virginia responses |
| Requests for production | production | outgoing, response, follow-up | Optional definitions and blank prompts in outgoing FULL layouts. Preserve actual responses, objections and withholding in response documents. |
| Requests for admission | admissions | outgoing, response, follow-up | Answer and profile-specific signature |
| [Discovery Set certificate](#discovery-set-certificates) | certificate | certificate | Selected served documents, party types, recorded service and saved contact blocks |
| Subpoena preparation worksheet | subpoena | outgoing, follow-up | District worksheet with recorded authority, no incoming response |

An XML fixture is the ordered presentation data from Discovery, separate from the customer API JSON. The root is `discovery` with `kind` and `documentType`. Each `paragraph` has literal text, `role`, `bold` (true or false) and sometimes a string `number`, e.g. 2(a). Preserve whitespace, newlines, empty responses, repeated roles and all paragraph order. A paragraph stylesheet emits an intermediate `layout` with one `p` per paragraph plus optional fixed text. Discovery turns those into Word paragraphs and sends a literal package to Render. Do not upload the intermediate XML as a stored Render template.

## Answer and response templates

For completed answers, use the FULL starter for the matching kind and set `documentType="response"`. An outgoing request with a blank prompt uses a different dataset.

| Request | FULL starter | Fictional input |
|---|---|---|
| Interrogatories | [Answers and objections](../assets/full/interrogatories-answers-v1.xml) | [Standard](../assets/interrogatories/response.xml) or [structured](../assets/interrogatories/response-structured.xml) |
| Requests for admission (RFAs) | [Answers and objections](../assets/full/admissions-answers-v1.xml) | [Admissions](../assets/admissions/response.xml) |
| Requests for production (RPDs) | [Responses and objections](../assets/full/production-answers-v1.xml) | [Production](../assets/production/response.xml) |

Iterate over the supplied paragraphs in order. Keep each request label, subpart, request text, answer label, response, and any objection. Preserve multiline text and repeated response rows. Keep the production withholding statement with its objection. Use the supplied signature, verification, service and internal rows. Never add a missing answer or infer an admission.

Preview with the matching response example. For structured interrogatories, leave each response in a top-level Word paragraph so Discovery can insert its verified table. Check the result with both examples.

## Choosing a layout in Discovery

Under Settings → Rendering, choose Set as default and select the document type. Outgoing requests, responses and follow-ups have independent defaults. A staff member can override a layout for one draft before approval.

For server integrations, GET `/api/v1/discovery/customer/layouts` lists the available layout IDs, revisions, document types and defaults. When creating a set, pass the matching selection, for example `"layouts":{"response":{"id":"production-answers-v1","revision":0}}` for a production response. Omit unselected types. Refresh the catalog if a revision is stale. See the [customer API guide](https://help.feradel.com/feradiscovery-api/).

## Request datasets

Use the calculated `/discovery/@shortCaption` for a running footer when supplied. Keep the full caption in the body. In [the structured response sample](../assets/interrogatories/response-structured.xml), match each `/discovery/answerTables/table` to its response by `@number`. The first row holds the headings. Preserve the exact response paragraph once, directly in the document body, for Discovery to substitute a Word table. Inside a table cell it retains the labeled text. A Parts answer groups related values as text.

Structured answers can include optional Additional comments. A Word table shows the comment in a separate response paragraph immediately after the table. That paragraph shares the original request number. In the XML for question 5, the readable fallback text in the table-bearing response also includes the comment. Preserve both reviewed response paragraphs in order for Discovery to substitute the table and display the comment once. For question 6 (Parts) and question 7 (no responsive information), the comment is part of the single response paragraph.

An attorney can mark a blank or partial answer as resolved. The XML keeps the original request number and response paragraph. A resolved partial Table answer is exported as labeled text with unfilled values left blank, as in question 8. A blank resolved answer retains its empty response paragraph and answer label, as in question 9. Preserve both in order. Discovery records the resolution during review. There is no resolution flag in the rendering XML.

## Response recipients for interrogatories, production and admissions

Newly approved interrogatory, production and admission responses can include one optional plain-text element at `/discovery/serviceRecipient`. Each newline separates two lines of the certificate recipient block. Approval captures the opposite caption party's saved contact from the linked Discovery Set in the same case. Both names must match unambiguously. The saved serving direction does not control who receives the response. In the staff Discovery Set picker, choose **Edit counsel and fax**. Each side supports a primary contact and up to 19 additional attorneys in `additionalCounsel`. Each can have a bar number, firm, address, locality, phone, fax and email. Identical office details print once with all associated names and emails. A blank line separates different offices. The optional fax line starts with `Fax: `. Existing single-contact layouts consume the same multiline string. Self-represented recipients use their own names and contact information. A missing lawyer on a represented side or a conflicting party assignment leaves the element absent. Reapprove after correcting contacts. No service date or method is inferred.

For a closing that uses that field, set `fdResponseClosing` to `separate-oath-v2` for interrogatories, `production-response-v1` for production or `admissions-response-v1` for admissions. Keep the responding party or attorney signature prompt when present in admissions. Only stock unsigned counsel and service prompts can be replaced for production and admissions. The optional opening uses both caption names and roles with “by counsel, and hereby responds to the Requests for Production of Documents” or “by counsel, and hereby responds to the Requests for Admission” before the propounding party clause. Declare `<xsl:variable name="fdServiceRecipient" select="string(discovery/serviceRecipient)"/>` in the document stylesheet. When populated, emit its exact lines in one paragraph using `tokenize($fdServiceRecipient, '&#10;')` with a Word break between lines. Otherwise use the original `fdRecipient` fallback. Each standard response sample includes fictional counsel. The structured preview tests missing contact data. The v1 closing and existing approved revisions keep their original behavior.

## Discovery Set certificates

For a standalone Certificate of Discovery, Certificate Regarding Discovery or Discovery Set certificate of service, start with the [fictional dataset](../assets/certificate/certificate.xml). Its root is `<discovery kind="certificate" documentType="certificate" shortCaption="Morgan v. Ellis">`. A `certificate` paragraph in an outgoing request is part of that request and uses its original kind.

The user selects one or more served Word versions from one Discovery Set, at most one per request. They must have matching recorded service dates, methods and recipients. Use the **first selected version’s saved review** for the caption, party types, serving side and contact blocks. Later edits to defaults or address books do not change it. Keep the recorded delivery facts even when counsel’s contact information differs.

| Source in input order | What to render |
| --- | --- |
| `court` | Optional court and venue. Omit this line when absent. |
| `plaintiff`, then `case` | One multiline caption holds both names, their configured types and the intervening `v.`. The next row holds the docket. There is no separate `defendant` row. |
| `title`, then `parties` | Keep **Certificate of Service** as supplied. The `parties` row names the Discovery Set. |
| First `certificate` | Certification statement before the list. |
| One or more `request` rows | Each is a numbered served document title in selection order. Preserve the entire text once. Skip RFA/RPD labels, definitions and response prompts. |
| Remaining `certificate` rows | Service date, method, recorded recipients, party served with its role, then an optional multiline contact block. Discovery omits the block when it duplicates the recorded recipient. |
| `signature` rows | Serving party with its role, signature line and saved signature block or a blank printed-name line. |
| `/discovery/@shortCaption` | Calculated footer caption, independent of who served the documents. Keep the full caption in the body. |

Contact details arrive as formatted lines. Preserve names, addresses, bar numbers and contact details as supplied. Keep self-represented parties’ own details. Older records may have only a recipient or blank signer fields. Report omissions without inferring counsel, switching sides or borrowing details from another version.

Under **Settings → Rendering → Discovery Set certificates**, upload the [general FULL layout](../assets/full/certificate-general.xml), the [Virginia FULL layout](../assets/full/certificate-virginia.xml) or the [paragraph stylesheet](../assets/certificate.xsl). The Virginia example adds a fixed state heading, a caption table, page borders and a running footer. Use distinct filenames when delivering the layout and its sample input. Only the layout goes into the upload control. Preview before changing any default.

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

Use this option when Settings → Rendering explicitly accepts FULL XML. Choose the [outgoing RFA](../assets/full/admissions.xml), [outgoing RPD](../assets/full/production.xml) or [certificate](../assets/full/certificate-general.xml) starter and keep its package structure, namespaces, XSLT guard, selectors and matching internal relationships. Upload the file rooted at `root`. A file rooted at `discovery` is sample input only.

Discovery supports a restricted set of inline XSLT for Word. Use the example's role filters, value selectors, line splitting, conditional formatting and loops. Keep every reviewed paragraph and its text in order. The case caption may split into the example's table. Prefer fixed Word styles, page fields, widths, spacing and font names. Keep the file within 64 KiB. Avoid custom XPath, external links, includes, macros, additional parts and dynamic attribute expressions. See [Word package authoring](word-package.md).

The RFA and RPD starters are outgoing only. The certificate starters accept only Discovery Set certificates. Choose a compatible layout for responses or follow-ups. If FULL upload is unavailable, use a paragraph stylesheet for that version or deliver the FULL package separately for a compatible service.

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

The firm administrator uses Settings → Rendering in versions with this section. A paragraph layout covers all documents of the chosen kind. New request reviews pin the version. Standalone certificates use the current certificate default when downloaded. Request wording is separate under Settings → New requests. [Download defaults](https://help.feradel.com/feradiscovery-default-templates/).
