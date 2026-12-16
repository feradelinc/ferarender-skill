# FeraRender skill

Create editable XML and XSLT templates from a description and a sample dataset. You can author templates without a Feradel account. Rendering a Word document with FeraRender requires access to an authorized online service.

## Get started

1. Download [the skill ZIP](https://github.com/feradelinc/ferarender-skill/releases/latest/download/ferarender.zip) and extract it. Add the `ferarender` folder to the skills directory of your agent, or install the [skill folder](ferarender) directly from GitHub. For Codex, the personal skills directory is `~/.agents/skills/`.
2. Open a new session and try the example below.
3. Review the field mapping. For a hosted preview, use your authorized FeraRender connection or a compatible version of FeraDiscovery under **Settings → Rendering**. Keep credentials in the host application.

> Use $ferarender to make a Word template with the fictional outgoing admissions data. Put the case number on the right, keep the request numbers as supplied and show the short caption and page number in the footer. Tell me which fields are missing.

## Example files

| File | Use |
| --- | --- |
| [FULL RFA template](ferarender/assets/full/admissions.xml) | Outgoing requests for admission, with a caption table, inline XSLT, repeating requests and a running footer. Use where the destination accepts FULL XML. |
| [FULL RPD template](ferarender/assets/full/production.xml) | Outgoing requests for production with numbered definitions and a blank **Response:** after each request. Try the [fictional inventory data](ferarender/assets/production/outgoing.xml) and review the [RPD rules](ferarender/references/discovery.md#outgoing-rpd-definitions-and-prompts). |
| [Discovery Set certificate](ferarender/assets/full/certificate-general.xml) | General FULL layout for a Certificate of Discovery. The [sample dataset](ferarender/assets/certificate/certificate.xml) includes two served documents, both parties, their roles and counsel. A [paragraph stylesheet](ferarender/assets/certificate.xsl) is also available. |
| [Virginia certificate](ferarender/assets/full/certificate-virginia.xml) | FULL layout with a fixed Virginia heading, caption table and running footer. See the [certificate mapping and upload instructions](ferarender/references/discovery.md#discovery-set-certificates). |
| [RFA sample input](ferarender/assets/admissions/outgoing-set-defaults.xml) | Fictional data for the Word template. This file supplies the values. |
| [Paragraph stylesheet](ferarender/assets/admissions.xsl) | Style the ordered paragraph rows in Discovery versions that accept XSLT. |

See [the data guide](ferarender/references/discovery.md) and [Word package examples](ferarender/references/word-package.md). The samples demonstrate formatting and use fictional content. Replace them with reviewed wording for your own documents.

The download contains instructions, agent metadata, reference material and template examples. Feradel hosts the API, compiler and rendering engine. The download grants no service access. Keep confidential documents, case details and credentials out of public issues and contributions.

## Maintaining Discovery templates

When a shared dataset or template changes, follow the [Help and downloads checklist](ferarender/references/discovery-release.md). It covers the Help articles, shared files in the Discovery ZIPs, the public skill release and verification of the published downloads.
