<!--
SPDX-FileCopyrightText: 2025 The Open Source Project Template Authors

SPDX-License-Identifier: CC0-1.0
-->

<!-- markdownlint-disable MD013 -->

# The Open Source Checklist

## About

It is easy to overlook important tasks when releasing and maintaining an open source project. This checklist helps ensure that a project follows good practices for governance, development, licensing and security.

Use it as a discussion starter for the team and as a foundation for continuous improvement. Requirements that are not yet automated should be verified during the release review.

## Archiving and deprecating a project

- Must use the repository platform's archive function when the project is no longer maintained.
- Must state prominently in the README that an archived project is no longer maintained.
- Must update `developmentStatus` in `publiccode.yml` to `obsolete`.
- Should provide a migration path or point to a maintained replacement when one exists.

## Documentation

- Must include the relevant community health files, such as `README.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `GOVERNANCE.md` and `SECURITY.md`.
- Must replace all examples and placeholders inherited from the repository template.
- Should include usage documentation and an architecture description appropriate to the project.
- Should document how to install, configure, operate and upgrade the software.

## Legal and licensing

- Must use EUPL-1.2 as the default software license unless another license has been explicitly approved.
- Must ensure that third-party licenses are compatible with the project's license and intended distribution.
- Must include the complete license text in `LICENSE` and use the SPDX identifier `EUPL-1.2` in metadata.
- Must keep `publiccode.yml` accurate and update it for each release.
- Should use SPDX copyright and license declarations. Consider adopting the [REUSE specification](https://reuse.software/) when license compliance is automated.

### Name and trademark review

- Should ensure that the project name does not conflict with an existing project or infringe a trademark.
- Should perform a general search for the proposed project name.
- Should perform a [trademark search](https://search.prv.se/#/trademark) when relevant.

## People and maintenance

- Must name a team, role or individual responsible for maintenance in the README.
- Must identify a person responsible for technical maintenance in `publiccode.yml`.
- Must assign responsibility for handling security reports.
- Must establish a process for reviewing contributions and responding to issues.
- Must periodically review repository access, maintainers and code owners.
- Should use `CODEOWNERS` to request review from the appropriate maintainers.
- Should establish a release and communication plan.

## Project quality

- Must require review before changes are merged into protected branches.
- Must define an appropriate test strategy and quality goals.
- Must make installation and basic use reproducible from the documentation.
- Should provide examples and pre-built releases when they make adoption easier.

## Releases and versioning

- Should follow [Semantic Versioning 2.0.0](https://semver.org/) when it fits the project.
- Must maintain release notes or a changelog.
- Must update `softwareVersion` and `releaseDate` in `publiccode.yml` when those fields are used.

## Security

This section is based on guidance from the [Open Source Security Foundation](https://best.openssf.org/) and OWASP.

### Repository security

- Must require multifactor authentication for maintainers.
- Must protect the default and release branches.
- Must restrict push, merge and release permissions according to least privilege.
- Must prevent secrets, credentials and personal data from being committed.
- Should use signed commits or signed release artifacts where the platform and workflow support them.

### Security and data protection by default

- Must use secure defaults and least privilege for users, services and automation.
- Must document authentication, authorization, external interfaces and trust boundaries.
- Must perform an appropriate threat assessment for security-sensitive changes.
- Must minimise personal data and document its purpose, legal basis, access and retention.
- Must not use production personal data in development or testing without explicit approval and appropriate protection.
- Must assess whether processing requires a data protection impact assessment.
- Should verify that logs, analytics, telemetry and test fixtures do not expose unnecessary personal data.

### Contributions

- Must review contributions before merging.
- Should keep changes understandable and reasonably scoped.
- Should avoid opaque binaries in source control.

### Dependencies and vulnerability detection

- Must use automated dependency updates and vulnerability monitoring for maintained dependencies.
- Must use secret scanning in the development or CI workflow.
- Must run relevant linters and security checks in CI.
- Must define a process and response time for critical vulnerabilities.
- Should use software composition analysis to identify vulnerable or incompatible dependencies.
- Should use static application security testing where it provides useful coverage.
- Should evaluate the security and maintenance health of new direct dependencies.
- Should prefer package managers and commit their lockfiles where supported.

### Publishing

- Must restrict permissions for publishing packages, containers and releases.
- Should produce an SBOM for released software and containers.
- Should sign releases and published artifacts where practical.
- Should provide clear upgrade and deprecation guidance.

### Security policy

- Must include `SECURITY.md` with a private reporting channel and a description of the handling process.
- Must use a monitored security mailbox following [RFC 2142](https://www.rfc-editor.org/rfc/rfc2142).
- Must not ask reporters to disclose an unresolved vulnerability in a public issue.
- Public web services must publish [RFC 9116](https://www.rfc-editor.org/rfc/rfc9116) `security.txt` metadata at `/.well-known/security.txt` over HTTPS.
- Must keep the `security.txt` `Expires` field in the future and verify that the file is externally reachable.
- Should set the expiration less than one year ahead and automate renewal reminders or validation.

## Recommended tools and guidance

- [OpenSSF security guides](https://best.openssf.org/)
- [OpenSSF Scorecard](https://scorecard.dev/)
- [OWASP Application Security Tools](https://owasp.org/www-community/Free_for_Open_Source_Application_Security_Tools)
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/)
- [OWASP Application Security Verification Standard](https://owasp.org/www-project-application-security-verification-standard/)
- [SLSA](https://slsa.dev/)
- [Sigstore](https://www.sigstore.dev/)

## Specifications and standards

- [EUPL-1.2](https://spdx.org/licenses/EUPL-1.2.html)
- [REUSE](https://reuse.software/)
- [Conventional Commits](https://www.conventionalcommits.org/en/v1.1.0/)
- [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
- [Semantic Versioning](https://semver.org/)
- [Contributor Covenant](https://www.contributor-covenant.org/)
- [publiccode.yml](https://yml.publiccode.tools/)
- [Standard for Public Code](https://standard.publiccode.net/)

<!-- markdownlint-enable MD013 -->
