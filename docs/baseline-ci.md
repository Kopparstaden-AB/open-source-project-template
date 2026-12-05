<!--
SPDX-FileCopyrightText: 2026 Kopparstaden AB

SPDX-License-Identifier: CC0-1.0
-->

# Baseline CI

The project template provides a common baseline for automated quality,
compliance and security checks.

These checks complement human review and project-specific verification.
Passing all baseline checks does not guarantee that a project is secure.

## Workflow structure

| Workflow | Purpose |
| --- | --- |
| `.github/workflows/compliance.yml` | Quality, metadata and contribution compliance |
| `.github/workflows/security.yml` | Security and software supply chain checks |

Both workflows run on pull requests targeting `main`, pushes to `main`
and manual invocation.

The DCO check runs only on pull requests.
The security workflow also runs daily at 03:17 Europe/Stockholm time.

## Compliance checks

| Check | Tool | Failure condition |
| --- | --- | --- |
| Validate REUSE | REUSE | Missing or invalid licensing metadata |
| Validate Publiccode | publiccode-parser | Missing or invalid project metadata |
| Validate DCO | Git and Python | Missing or mismatched author sign-off in non-merge commits |
| Validate Renovate | Renovate config validator | Invalid configuration or required configuration migration |
| Validate Markdown | Rumdl | Markdown rule violations |
| Validate YAML | Yamlfmt | Invalid YAML or formatting violations |

## Security checks

| Check | Tool | Failure condition |
| --- | --- | --- |
| Secret scanning | Gitleaks | Detected secrets in files or available Git history |
| Vulnerability scanning | Trivy | HIGH or CRITICAL vulnerability findings |
| Misconfiguration scanning | Trivy | HIGH or CRITICAL misconfiguration findings |
| Validate GitHub Actions | Actionlint | Invalid GitHub Actions workflow definitions |
| Audit GitHub Actions security | Zizmor | Reported workflow security findings |

Scanner execution errors must not be treated as successful checks.

## Security policy

Vulnerabilities and misconfigurations are reported at all severity levels.
HIGH and CRITICAL findings fail the corresponding CI job.

Vulnerabilities are not excluded solely because a fix is unavailable.

Do not introduce scanner exclusions, suppress findings or weaken security
thresholds without documented review and authorisation.

A failed security check must be investigated before merging the change.
Risk acceptance is a separate decision and is not implied by a successful build
or an approval of the source code.

## Local verification

Contributors may use their preferred development environment and tool manager.

Use the tool versions declared in the corresponding CI workflows to obtain
comparable results.

Run the following commands from the repository root.

| Tool | Local command |
| --- | --- |
| REUSE | `reuse lint` |
| Publiccode parser | `publiccode-parser --no-network publiccode.yml` |
| Renovate validator | `renovate-config-validator --no-global --strict renovate.json` |
| Rumdl | `rumdl check .` |
| Yamlfmt | `yamlfmt -lint .` |
| Gitleaks | `gitleaks git --log-opts="--all" --redact .` |
| Gitleaks | `gitleaks dir --redact .` |
| Actionlint | `actionlint` |
| Zizmor | `zizmor --offline --persona=regular --no-config .` |

Use Git sign-off when creating commits:

```console
git commit --signoff -m "fix: describe the change"
```

For deeper workflow security auditing:

```console
zizmor --offline --persona=auditor --no-config .
```

For local Trivy security gate verification on Linux:

```console
trivy fs --scanners vuln --include-dev-deps --severity HIGH,CRITICAL --ignorefile /dev/null --exit-code 1 .
trivy fs --scanners misconfig --severity HIGH,CRITICAL --ignorefile /dev/null --exit-code 1 .
```

On Windows, replace `/dev/null` with the path to an empty temporary file
outside the repository.

The workflow definitions are the authoritative reference for the complete
scanner commands and their parameters.

## Workflow security

The baseline workflows use the following security controls:

- Minimal GitHub token permissions.
- Full commit SHA pinning of GitHub Actions.
- Digest pinning of scanner container images.
- Explicit versions for installed tools.
- Disabled persistence of Git checkout credentials.
- Job execution timeouts.
- Read-only repository mounts for containerised scanners.
- No repository-specific secrets for baseline checks.

Changes to workflows, scanner configuration and security thresholds must be
reviewed as security-sensitive changes.

## Known limitations

- Publiccode validation does not verify external URL availability.
- Renovate validation does not verify remote preset access or bot operation.
- DCO validation checks author sign-offs, not cryptographic signatures.
- Gitleaks history scanning is limited to available Git references.
- Trivy cannot assess unsupported dependency or configuration formats.
- Zizmor offline mode does not perform network-dependent audits.
- Tool version pinning does not guarantee fully reproducible environments.
- Scheduled GitHub Actions runs may be delayed or disabled due to inactivity.

Successful scans must not be interpreted as proof that no vulnerabilities
or security weaknesses exist.

## Repository protection

Repository administrators must configure the applicable baseline checks as
required status checks and verify that the rules are actively enforced.

Workflow execution alone does not prevent merging a failing pull request.

Projects must supplement the baseline with appropriate build, test, packaging,
release and deployment verification.

The baseline does not replace project-specific security testing or human
review.
