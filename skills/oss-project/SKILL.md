---
name: oss-project
description: "Prepare, audit or polish a repository for possible open-source publication. Use for license readiness, community files, contribution paths, release safety, README and download-site consistency, including private projects with public binaries. Skip unrelated feature work and routine internal edits."
metadata:
  tier: core
  version: 0.2.0
  kind: reference
user-invocable: true
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Glob
---

# Preparing a repository for open source

Treat source access, permission to reuse the code, distribution of builds and deployment of a website as separate decisions. A team can offer free downloads, keep the source private and postpone choosing a license.

## Scope of the request

| Request | What to deliver |
| --- | --- |
| Audit | Read-only findings with evidence, affected files and concrete next actions. Keep drafts and changes out of the repository. |
| Prepare or polish | Improve the requested files and check them against the product. Preserve current visibility, release triggers, license terms and access rules. Identify decisions still needed. |
| Start a project | Choose only the templates that serve the actual audience and toolchain. Leave unconfirmed license, distribution and governance choices open. |
| Publish | Identify the exact target, version, audience and permissions covered by the request. Verify the release conditions and execute only the authorized steps. Check what recipients can actually access. |

Honor decisions already supplied. If a rights holder defers a license choice, skip that decision and continue the other preparation. Never infer permission to open a repository, change rights, transfer ownership, deploy a site, send a message or publish to a registry from a request to prepare files.

## Evidence before changing files

- Follow project instructions. Inventory existing community files in the root, `.github/`, `docs/` and organization defaults. Read manifests, lockfiles, release scripts, CI, existing project records and the current site. Check the working tree for overlapping edits.
- Trace a real path from discovery to a first successful use. Distinguish an installed CLI, a desktop installer and a library. Distinguish a release from a CI artifact that expires or requires sign-in.
- Check command names and supported versions against the actual code and runner configuration. Use the existing package manager, language and test conventions. Keep a working process intact unless the request covers changing it.
- Trace public claims back to a tag, a build or a reproducible check. Preserve useful examples, old links and technical detail when shortening an existing README. Keep a short entry point with links to deeper guides.

## Licenses and distribution

**Own work.** Inspect the license text, file headers, package metadata, exceptions and contributor agreements. Preserve existing grants. Record conflicting evidence instead of replacing it. For unlicensed work, omit license badges and claims of open-source status. When authorized, use the exact approved text, correct holders, years and scope. Check metadata against the [SPDX license list](https://spdx.org/licenses/). Consult [GitHub's licensing guidance](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository).

**Third-party material.** Inspect what ships in each build and what the app downloads later. Cover vendored code, native binaries, transitive runtime packages, modified files, fonts, media, models and example data. Record component, version or revision, origin, modifications, terms, required notices and their delivered location. Check source offers, patches, rebuild or replacement requirements where applicable. Open the actual archive and follow the source links. Separate build-tool advisories from runtime findings. Flag uncertain ownership or obligations for a qualified reviewer without issuing legal clearance.

**Visibility.** Before a private repository becomes public, examine branches, tags, history, contributor identities, infrastructure details, issues, PRs, logs, attachments, release assets, wikis and linked services. Scan for secrets and personal data. Report paths and categories without reproducing sensitive values. A clean scan covers only what it inspected. If something leaked, arrange revocation or rotation before any separately authorized history rewrite. Check [visibility consequences](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/managing-repository-settings/setting-repository-visibility) and the project's publication authority.

## Files people use

Use the [README starter](templates/README.md.tmpl) as an outline. Write the first useful result, requirements, installation, one working example with expected output, support, contribution path and accurate license status. Only show badges that resolve for the intended audience. Match the project's voice. For an existing site, align the name, version, screenshots, permissions, support and license information. Do not copy private URLs into a public page.

| Need | Useful content |
| --- | --- |
| Contributions | `CONTRIBUTING.md` with reproducible setup, tests, branch and review expectations. Explain who may contribute while access is limited. |
| Confidential reports | `SECURITY.md` with a confirmed private channel, supported versions or a stated support boundary and redaction guidance. Verify that private reporting is enabled before advertising it. |
| Participation | `CODE_OF_CONDUCT.md` with expectations, contacts and a realistic handling process. Keep attribution and license terms for any adopted text. |
| Change history | `CHANGELOG.md` based on real tags and user-visible changes. Distinguish unreleased work. Preserve the existing format or consult [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). |
| Distribution | `RELEASING.md` with build, review, signing, packaging, versioning, verification and rollback steps. State which checks require a person or hardware. |
| Reports and review | Adapt the [bug](templates/.github/ISSUE_TEMPLATE/bug_report.md), [feature](templates/.github/ISSUE_TEMPLATE/feature_request.md) and [PR](templates/.github/pull_request_template.md) examples. Request synthetic reproductions and identify a private path for sensitive material. |

For a small tool, one good page can cover several needs. Prefer the project's existing decisions and roadmap over a second copy. The optional [agent guide](templates/AGENTS.md.tmpl), [architecture](templates/CONTEXT.md.tmpl), [decision log](templates/DECISIONS.md.tmpl) and [roadmap](templates/ROADMAP.md.tmpl) suit projects that need distinct entry points. Keep agent instructions specific to the repository. Document ownership, constraints, key paths, verification commands, failure modes and any real approval boundaries. A proposal remains a proposal until the project's decision maker accepts it.

Replace each `{{PLACEHOLDER}}` in generated files with verified content or omit the section. Check rendered examples, headings and relative links. There is no generator or automatic language detection in this reference.

## CI and release safety

Check permissions and triggers before suggesting a workflow. Preserve working tests, security scans and protected environments. Run untrusted PR code with read-only permissions and without secrets. Pin third-party actions to verified commit IDs. Check that the selected versions and runtimes are still supported. Use [GitHub's secure use reference](https://docs.github.com/en/actions/reference/security/secure-use).

The [CI example](templates/.github/workflows/ci.yml) assumes a Node project with `.nvmrc`, a pinned pnpm `packageManager`, a lockfile and working typecheck, test and build scripts. The [manual package check](templates/.github/workflows/release.yml) lists candidate npm package files without releasing them. Neither example applies to every project. Only install workflows within the requested scope. Validate them with the target repository's tools.

For authorized publication, verify the registry and package owner, version availability, license and included files before upload. Use a protected release job limited to the required permissions. Prefer [trusted publishing for npm](https://docs.npmjs.com/trusted-publishers/) where available. Claim signatures or provenance only after checking the released artifacts.

## Evidence for the handoff

| Surface | Evidence to collect |
| --- | --- |
| Fresh checkout | Follow the documented setup and test path on supported systems. Report skipped checks and reasons. |
| Package | Inspect the actual file list, install in isolation and run the documented example. Check required notices and absence of credentials and personal data. |
| Website | Test the intended audience with and without authentication as appropriate. For public downloads check final URL, file type, size and digest against the reviewed release. A login page can return HTTP 200. |
| Platform selection | Test supported systems, mobile, unknown and JavaScript disabled. Keep alternative downloads visible. A browser's OS hint alone cannot reliably identify the CPU. |
| Repository | Verify documentation links, issue templates, private reporting, CI results for the current commit and effective visibility. |

Report what changed, what passed, what remains unverified and what is actually live. Distinguish blockers to a particular release from other work that can proceed. For a requested repository description, topics or website field, base suggestions on demonstrated functionality. Change host settings only when authorized.
