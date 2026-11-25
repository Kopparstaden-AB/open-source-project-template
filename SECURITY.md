<!--
SPDX-FileCopyrightText: 2025 The Open Source Project Template Authors

SPDX-License-Identifier: CC0-1.0
-->

# Security Reporting

If you've found a security vulnerability, we appreciate you taking the time to
report it privately. Please follow these guidelines to submit your report.

## Supported versions

Each project must document its supported versions before its first release.
Unless a project states otherwise, only its latest supported release should be
assumed to receive security fixes. Archived projects do not promise fixes, but
reports are still assessed to understand risks to users.

## Reporting

Send vulnerability reports to <mailto:security@kopparstaden.se>. This functional
mailbox follows the convention defined by
[RFC 2142](https://www.rfc-editor.org/rfc/rfc2142).

Include the following information when available:

1. **Affected project**
   - Include the full URL of the affected project repository.
   - Example: <https://git.example.org/organisation/project>
   - Identify affected versions, components or configurations.

2. **Public disclosure**
   - State whether the vulnerability has already been discussed or disclosed
     publicly and provide relevant links.

3. **Technical details**
   - Describe the vulnerability, impact and realistic attack scenario.
   - Provide minimal reproduction steps or a proof of concept when safe.
   - Describe any known mitigation or workaround.

Do not include secrets, unnecessary personal data or production data in the
initial report. Ask the security contact to arrange an appropriate transfer
method when sensitive supporting material is necessary.

## What to expect

Reports are handled on a best-effort basis. The project team will acknowledge
and triage reports as soon as practical, may request additional information, and
will coordinate remediation and disclosure with the reporter when possible.
Timelines depend on severity, complexity, affected users and release constraints.
Material status changes should be communicated to the reporter.

Credit is provided when requested and appropriate, unless the reporter prefers
to remain anonymous.

## Confidentiality and responsible testing

Keep unresolved vulnerability details confidential until disclosure has been
coordinated with the project. Do not report them in a public issue.

Avoid privacy violations, service disruption, destructive testing and access to
data that you do not own or have permission to use. Stop testing and report the
issue if sensitive data is encountered.

## Machine-readable security contact

Public web services should publish a
[`security.txt`](https://www.rfc-editor.org/rfc/rfc9116) file at
`/.well-known/security.txt`. The file provides a machine-readable route to this
policy and the security mailbox.

See [`docs/security.txt.example`](docs/security.txt.example) for a starting
point. Adding the example to a repository does not publish it: service owners
must deploy it at the root of every relevant HTTPS origin and keep its `Expires`
field current.

Thank you for helping to improve the security of our project!
