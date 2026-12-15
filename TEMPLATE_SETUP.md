<!--
SPDX-FileCopyrightText: 2026 Kopparstaden AB

SPDX-License-Identifier: EUPL-1.2
-->

# Repository setup checklist

Complete this checklist before making a project created from this template
public. Remove this file and the setup notice in `README.md` when initialization
is complete.

## Project identity and documentation

- [ ] Replace the title and introductory text in `README.md`.
- [ ] Document the intended users, scope, limitations and development status.
- [ ] Provide verified installation, quick-start, usage and support information.
- [ ] Replace or remove every remaining instructional placeholder.
- [ ] Add only badges backed by checks or services enabled for this repository.
- [ ] Review `CHANGELOG.md` and start recording project changes.

## Metadata

- [ ] Update every project-specific field in `publiccode.yml`, including the
      name, repository URL, software type, platforms, development status,
      descriptions, features, owner, maintainer and available languages.
- [ ] Set the repository description, website and topics.
- [ ] Confirm that English is the primary documentation language and document
      any maintained translations.

## Licensing and contributions

- [ ] Confirm EUPL-1.2 as the software license or obtain approval for another
      license and update `LICENSE`, `LICENSES/`, `README.md` and
      `publiccode.yml` consistently.
- [ ] Add SPDX copyright and license declarations to new source files.
- [ ] Verify that third-party and generated files have compatible licenses and
      correct attribution.
- [ ] Confirm the DCO sign-off and contribution requirements in
      `CONTRIBUTING.md`.

## Ownership and governance

- [ ] Confirm the project maintainers and update `README.md` and
      `GOVERNANCE.md`.
- [ ] Confirm the technical contact in `publiccode.yml`.
- [ ] Verify that `CODEOWNERS` identifies the correct project maintainers
      and that the listed users or teams have the required permissions.
- [ ] Confirm who may approve changes, create releases and administer the
      repository.

## Security and data protection

- [ ] Confirm that `security@kopparstaden.se` is the correct private reporting
      route for the project.

- [ ] Review `SECURITY.md` for project-specific scope and supported versions.
- [ ] Do not replace generic example URLs with internal or production URLs
      unless they are real public policy endpoints.
- [ ] Assess security threats, personal-data processing and the need for a DPIA.
- [ ] Ensure examples, tests and documentation contain no secrets or personal
      data.
- [ ] Plan publication of `/.well-known/security.txt` for every relevant public
      HTTPS origin; the repository example does not publish it automatically.

## Repository labels

The shared label taxonomy is defined in
[`.github/labels.json`](.github/labels.json).

For GitHub repositories, use the provided synchronization script
with PowerShell 7 and an authenticated GitHub CLI.

Preview the required changes:

```powershell
.\scripts\sync-labels.ps1 -Repository "OWNER/REPOSITORY"
```

Apply the changes after reviewing the output:

```powershell
.\scripts\sync-labels.ps1 -Repository "OWNER/REPOSITORY" -Apply
```

Run the script again without `-Apply` to verify that all
managed labels are correctly configured.

- [ ] Verify that all shared labels are present.
- [ ] Confirm that issue templates reference existing labels.
- [ ] Confirm that Renovate uses the shared label taxonomy.

Repository-specific labels are permitted. The synchronization
script does not delete existing labels.

## Github configuration

- [ ] Create or verify all labels referenced by issue forms and Renovate.
- [ ] Protect the default branch against direct pushes, force pushes
      and deletion.
- [ ] Require pull requests and at least two independent authorised approvals.
- [ ] Require resolution of review conversations before merging.
- [ ] Dismiss stale approvals when new changes are pushed.
- [ ] Verify CODEOWNERS configuration and applicable review requirements.
- [ ] Restrict merge, release and administration permissions to authorised
      people or teams.
- [ ] Enable Renovate and verify access to the shared configuration.
- [ ] Configure the applicable CI checks as required status checks.
- [ ] Verify that repository rules are actively enforced.
- [ ] Verify that scheduled security scanning is enabled.

## Final review

- [ ] Verify all relative documentation links.
- [ ] Confirm that `publiccode.yml`, issue forms and repository settings match
      the project rather than this template.
- [ ] Complete the applicable items in
      [`docs/Open_Source_Checklist.md`](docs/Open_Source_Checklist.md).
- [ ] Remove this file and the setup notice in `README.md`.
