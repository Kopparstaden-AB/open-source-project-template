<!--
SPDX-FileCopyrightText: 2025 The Open Source Project Template Authors

SPDX-License-Identifier: CC0-1.0
-->

# Security Reporting

If you've found a security vulnerability, we appreciate you taking the time to
report it privately. Please follow these guidelines to submit your report.

## Reporting

To report a security vulnerability, please provide the following information:

1. **PROJECT**
   - Include the full URL of the affected project repository.
   - Example: <https://git.example.org/organisation/project>

2. **PUBLIC**
   - Indicate whether this vulnerability has already been publicly discussed
     or disclosed.
   - If so, provide relevant links.

3. **DESCRIPTION**
   - Provide a detailed description of the security vulnerability.
   - Include as much information as possible to help us understand and address
     the issue.

Send this information, along with any additional relevant details, to
<mailto:security@kopparstaden.se>. This functional mailbox follows the
convention defined by [RFC 2142](https://www.rfc-editor.org/rfc/rfc2142).

## Confidentiality

We kindly ask you to keep the report confidential until a public announcement
is made. Do not report unresolved vulnerabilities in a public issue.

## Notes

- Vulnerabilities will be handled on a best-effort basis.
- You may request an advance copy of the patched release, but we cannot
  guarantee early access before the public release.
- You will be notified via email simultaneously with the public announcement.
- We will respond within a few weeks to confirm whether your report has been
  accepted or rejected.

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
