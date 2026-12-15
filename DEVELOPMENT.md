<!--
SPDX-FileCopyrightText: 2025 The Open Source Project Template Authors

SPDX-License-Identifier: CC0-1.0
-->

# Development guide

This guide defines the development practices shared by projects maintained by
Kopparstaden AB. Project-specific commands and requirements belong in the
README or in a dedicated section of this document.

## Prerequisites

Before making changes:

1. Read [CONTRIBUTING.md](CONTRIBUTING.md) and the
   [Code of Conduct](CODE_OF_CONDUCT.md).
2. Install the runtimes and package managers declared by the project.
3. Use supported runtime versions and commit package-manager lockfiles.
4. Check the issue tracker for existing work and discuss substantial changes
   with the maintainers before implementation.

This template does not currently require a specific development environment
manager. If a project adopts `mise` or another tool, commit its configuration
and document the setup and update process here.

## Set up the project

Clone the repository and follow the installation instructions in the README.
The setup documentation must describe:

- required runtimes and supported versions,
- dependency installation,
- configuration needed for local development,
- how to start the application or run an example,
- any required external services.

Keep machine-specific configuration outside version control. Provide safe
example configuration when contributors need to create local files.

## Configuration and secrets

Never commit passwords, access tokens, private keys, production configuration
or personal data.

- Store local secrets in ignored files such as `.env`.
- Commit only sanitized examples such as `.env.example`.
- Use the repository platform or deployment environment for CI and production
  secrets.
- Revoke and rotate a secret immediately if it is exposed.
- Report suspected exposure according to [SECURITY.md](SECURITY.md).

The `.gitignore` file reduces accidental commits but does not replace secret
scanning or review.

## Security by design and by default

Security must be considered throughout design, implementation, review,
deployment and maintenance. A new installation must be secure without requiring
users or operators to discover and change unsafe defaults.

Projects must:

- deny access by default and grant only explicitly required permissions,
- apply least privilege to users, services, automation and credentials,
- avoid default passwords and disable unnecessary interfaces and debug modes,
- validate untrusted input and safely encode output,
- protect sensitive data in transit and at rest according to its risk,
- avoid exposing secrets or sensitive data in logs, errors and telemetry,
- fail safely when configuration or dependencies are missing or unavailable,
- document security-sensitive assumptions, permissions and trust boundaries,
- provide timely security updates for supported versions.

Changes affecting authentication, authorization, sensitive data, external
interfaces or trust boundaries must include an appropriate threat assessment.

## Data protection by design and by default

Projects must minimise the collection, use, storage and disclosure of personal
data. The default configuration must process only the personal data required
for the service's documented purpose.

When personal data is processed, projects must:

- document the purpose, legal basis and responsible organisation,
- collect only the data needed for that purpose,
- limit access according to least privilege,
- define retention and deletion rules,
- avoid personal data in logs, analytics and test fixtures,
- avoid production data in development and testing unless explicitly approved
  and appropriately protected,
- document processors, integrations and external recipients,
- support correction, export and deletion where required,
- assess whether a data protection impact assessment is required.

Security and data protection decisions that affect users or operators must be
documented with the related change.

## Make changes

Create a focused branch from the default branch. Keep changes limited to one
purpose and avoid unrelated refactoring.

When changing behaviour:

- add or update tests,
- update user and API documentation,
- update `CHANGELOG.md` when the change is notable,
- consider compatibility, migration and security implications,
- update `publiccode.yml` when release or project metadata changes.

## Quality checks

Before opening a pull request, run every check available for the project. This
normally includes:

- automated tests,
- formatting and linting,
- static or type analysis where applicable,
- documentation validation,
- dependency and vulnerability checks,
- secret scanning,
- build or packaging verification.

The shared quality, compliance and security checks are described in
[Baseline CI](docs/baseline-ci.md).

Contributors may use their preferred development environment and tool manager.

Each project must document its additional local verification commands in its
README or in this guide.

A pull request must not claim that checks passed unless they were actually run.

## Dependencies

Use the project's package manager for dependency changes and commit its
manifest and lockfile together.

- Prefer maintained dependencies with compatible licences.
- Avoid adding a dependency when the platform or standard library is enough.
- Review security, maintenance activity and licence compatibility before adding
  a direct dependency.
- Let Renovate manage routine version updates after the repository has been
  added to the organisation's Renovate configuration.

## Commits

Commits must follow [Conventional Commits](https://www.conventionalcommits.org/).
Write focused commits using the imperative mood, for example:

```text
fix: handle missing configuration
```

Contributors must certify that they have the right to submit their work by
adding a Developer Certificate of Origin sign-off:

```console
git commit --signoff -m "fix: handle missing configuration"
```

Sign commits cryptographically when required by the repository's branch and
release policy.

## Pull requests

Before requesting review:

1. Rebase or update the branch against the current default branch.
2. Complete the pull request template.
3. Describe the motivation, behaviour change and verification performed.
4. Link related issues and document breaking changes or migration steps.
5. Ensure that no generated output, credentials or unrelated files are
   included.

At least two independent authorised reviewers must approve a pull request
before it is merged.

Changes affecting protected or sensitive areas must also satisfy the
applicable CODEOWNERS review requirements.

All required status checks must pass before merging.

See [GOVERNANCE.md](GOVERNANCE.md) for the applicable review and merge
requirements.

## Releases

Maintainers are responsible for releases. Releases should:

- use semantic versioning when it fits the project,
- include release notes and an updated changelog,
- use tags that match the released version,
- update `softwareVersion` and `releaseDate` in `publiccode.yml`,
- publish source code and required notices under EUPL-1.2,
- include an SBOM and signed artifacts when the project's automation supports
  them.

The shared baseline checks are documented in
[Baseline CI](docs/baseline-ci.md).

Project-specific release automation and additional release requirements must
be documented separately.
