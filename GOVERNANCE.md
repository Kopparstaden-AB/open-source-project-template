<!--
SPDX-FileCopyrightText: 2025 The Open Source Project Template Authors

SPDX-License-Identifier: CC0-1.0
-->

# Governance

This document defines how the project is maintained and how decisions are made.
Project-specific maintainers and ownership must be recorded in `README.md` and
`CODEOWNERS`.

## Principles

Project governance is open, respectful and proportionate to the impact of a
decision. Maintainers should invite input from affected contributors and users,
record significant decisions, and follow the Code of Conduct.

Security incidents, personal data and other confidential matters are handled
privately even when the resulting decision is documented publicly.

## Roles

### Contributors

Contributors improve the project through code, documentation, issue reports,
reviews and discussions. Contributors must follow `CONTRIBUTING.md` and the Code
of Conduct but do not receive merge, release or administrative authority solely
by contributing.

### Maintainers

Maintainers are trusted contributors with responsibility for one or more of the
following areas:

- reviewing and merging contributions;
- maintaining quality, security and data-protection requirements;
- setting priorities and maintaining project documentation;
- coordinating releases and supported versions;
- triaging issues and security reports; and
- helping resolve technical and community disagreements.

Repository permissions should follow least privilege. Release and administrative
permissions may be limited to a subset of maintainers.

### Project owner

The project owner is the person or team accountable for the project's purpose,
resources and continued maintenance. The project owner confirms maintainer
appointments, resolves decisions that cannot reach consensus, and decides when
the project should be transferred or archived.

## Decision-making

Routine and reversible decisions may be made through normal issue and pull
request review. Significant or difficult-to-reverse decisions should be proposed
in an issue or another durable project record with enough time for relevant
stakeholders to comment.

Maintainers seek consensus, meaning that material concerns have been considered
and no maintainer responsible for the affected area has an unresolved objection.
When consensus cannot be reached, the project owner makes the final decision and
documents the outcome and rationale, except for confidential details.

A maintainer with a conflict of interest must disclose it and should not make the
final decision alone.

## Review and merge requirements

All changes to the default branch must be submitted through a pull request.

Every pull request must receive approval from at least two distinct,
authorised reviewers other than the pull request author.

All required status checks must pass before merging.
Review conversations must be resolved and approvals must be renewed when
changes invalidate previous reviews.

These requirements apply equally to contributors, maintainers,
administrators and automated contributions.

Changes to security controls, workflows and repository governance must
receive appropriate security-sensitive review.

Repository protection rules must actively enforce the applicable review
and verification requirements.

## Maintainer lifecycle

New maintainers are appointed by the project owner based on demonstrated
judgement, relevant expertise, sustained contributions and adherence to project
values. Access must be reviewed when responsibilities change or a maintainer is
inactive.

Maintainers may step down at any time. The project owner may remove access when
needed for security, inactivity, role changes or Code of Conduct enforcement.
Repository ownership and credentials must be transferred without unnecessary
delay.

## Releases and security

Only explicitly authorised maintainers may publish releases. Releases must follow
the documented review, security and provenance controls for the project.
Suspected vulnerabilities are handled privately according to `SECURITY.md`.

## Project transfer and archival

When active maintenance can no longer be provided, the project owner should seek
a responsible new maintainer or archive the repository. Archival must be clearly
communicated in the README and repository metadata, and must not imply continued
support.
