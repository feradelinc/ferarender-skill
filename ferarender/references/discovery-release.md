# FeraDiscovery Help and downloads

Use this checklist whenever a FeraDiscovery (FD) product dataset or template is added, changed, renamed or retired. This includes generated XML, field meanings, supported selectors, sample data, FULL packages, paragraph stylesheets, defaults and rendering behavior. Include Help and downloads in the same change and completion report, even if the request only names the API or template.

Keep a firm’s custom layout or matter-specific example private. Check whether the work also changes a shared product feature. Only the shared change belongs in public Help, with fictional data. Use the release authority already granted for the task. A local draft or review request stays local.

## 1. Find every affected copy

Compare the new producer output, starter and compiler rules with the prior release. Record the affected document kinds, filenames, field paths, optional values and behavior. Check the actual exported XML and official starter.

Open the current [dataset guide](https://help.feradel.com/feradiscovery-datasets/), [default templates guide](https://help.feradel.com/feradiscovery-default-templates/) and [FeraRender skill guide](https://help.feradel.com/ferarender-create-a-template-with-the-skill/). Follow related workflow articles and download links. Inspect the files inside every linked archive, including nested folders, guides, aliases and examples that reference the change. Add newly discovered downloads to the inventory. Do not assume the list below is exhaustive.

| Current download | Check for changes to |
| --- | --- |
| `feradiscovery-defaults.zip` | Combined starter layouts, examples and field guide |
| `feradiscovery-datasets.zip` | Sample XML, field guide and bundled certificate layouts |
| `feradiscovery-interrogatories.zip` | Interrogatory layouts and examples |
| `feradiscovery-production.zip` | RPD layouts and examples |
| `feradiscovery-admissions.zip` | RFA layouts and examples |
| `feradiscovery-subpoena.zip` | Subpoena layouts and examples |
| `feradiscovery-certificate.zip` | Standalone Discovery Set certificate layouts and example |
| [Public skill ZIP](https://github.com/feradelinc/ferarender-skill/releases/latest/download/ferarender.zip) | Public skill instructions, references, sample XML and templates |

All seven Discovery ZIPs currently include `dataset.md`, `certificate/certificate.xml`, `certificate-full.xml`, `certificate-virginia.xml` and `certificate.xsl`. **A change to a shared file must reach every archive containing it.** For example, changing the certificate dataset affects all seven. An RPD-only sample change normally affects the production, datasets and defaults ZIPs, plus the public skill if it ships that sample. Check the shared guide separately. Match content across differently named files, such as `certificate-full.xml` in Help and `assets/full/certificate-general.xml` in the skill.

## 2. Update the release together

- Update affected Help articles and excerpts, role and field tables, examples, file counts, download links, upload instructions and preview steps. Explain any compatibility limits or missing data. For a new type, add the relevant sample, starter, guide entry and download links. Remove obsolete guidance when replacing a feature.
- Update the maintained source files and rebuild every affected ZIP. Preserve unrelated files, established paths and existing public URLs where possible. Include the revised field guide in every package that ships it. Keep sample inputs distinct from uploadable layouts.
- Update the installed and public skill references and assets that describe or include the changed feature. When the public package changes, publish a versioned skill release with a working latest download. Keep personal conventions, client data, credentials and server software out of public files.
- Validate XML and XSLT, check all local references, and open every rebuilt archive. Compare the changed files with their intended sources. Test the affected layouts on the target Discovery version using fictional data. Check repeated rows, omissions, multiline values, numbering, captions and signatures as applicable. Report unavailable checks explicitly.

## 3. Publish and verify

For an authorized release, preserve the previous articles and downloads for recovery. Coordinate publication with the compatible product release. Replace the affected downloads, then publish the matching Help edits. Avoid changing firm settings or uploading to a customer workspace.

Read the published pages and follow their public links as a visitor. Confirm instructions, filenames, counts and examples match the release. Download and reopen each affected ZIP, check archive integrity and compare its checksum or extracted contents to the tested build. Check that replaced files are current at the original URLs, including cached links. Check the public skill download separately when affected.

Report the updated Help links, which downloads changed, the verification results and any remaining gaps. If a step is blocked by missing access, approval or a technical failure, finish the permitted work, retain the prepared files and name the exact pages, downloads or checks still pending. **Do not report the release as complete while applicable Help or downloads remain stale or unverified.**
