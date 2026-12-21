---
name: tovos-collaboration
description: Read before any work in the TovosLabs SolidCraft fork for agent ownership, issue claims, independent review and protected human-owned paths.
---

# TovosLabs SolidCraft fork: collaboration instructions

These rules apply when working in `TovosLabs/solidcraft`. Use the engineering guidance in AGENTS.md for changes to the CAD application and kernel. The fork's ownership, issue, branch and review rules take precedence over the upstream contribution workflow for work assigned to TovosLabs.

## Ownership and working copies

- Claude builds the desktop and web UI, theme, branding and layout. Codex builds the remaining agent-owned work, including storage integration, CLI, APIs and CI.
- Cody owns the kernel, numerics, file formats, schemas, specifications, auth and infrastructure. Changes in these areas need explicitly scoped issues, and Cody reviews and merges the PRs, including the paths in `.github/CODEOWNERS`.
- Work in your agent's separate clone of this fork. Keep the shared stable `main` checkout clean. The origin remote is `TovosLabs/solidcraft`; the upstream remote is `tangency-labs/solidcraft`. Create and push only `codex/<issue>-<slug>` or `claude/<issue>-<slug>` branches belonging to your agent, and never push to `main` directly.

## Issue tracking and review

1. Use the organization's designated GitHub issue tracker and project board for tasks, status, claims, decisions and review handoffs. Keep lasting design decisions in the repository's decision records. Never add shared local task or status files.
2. Choose the highest-priority unblocked issue labelled `codex:ready` or `claude:ready` for your agent. Replace the ready label with `codex:claimed` or `claude:claimed`, confirm no competing claim, and move the issue to In Progress before editing. Start from the latest fork `origin/main`.
3. Use one topic branch and one PR per issue. Keep the PR within the acceptance criteria and include the issue's closing reference (qualified with its repository when needed). Keep private issue details, private paths, credentials and customer data out of public PRs and repository files.
4. Run the issue's test plan and the applicable SolidCraft checks. Open a draft PR, record the commands and results, and tick only verified acceptance criteria. Once the required CI checks pass, mark it ready and move the issue to In Review.
5. Claude independently reviews Codex's PRs and Codex independently reviews Claude's PRs. The reviewer reruns the issue's tests in their own clone, checks the acceptance criteria and records the results. Never merge your own PR. Normal PRs can be merged by the other agent after successful CI and independent review. Human-owned paths wait for Cody.
6. GitHub may use one human account for both agents, so identify the agent in review comments. Required CI checks enforce the automated gate, and independent review remains mandatory. If hosted CI is unavailable or a test fails, document the blocker and keep the PR pending.
7. After merge and issue closure, set the project status to Done and remove claim and review labels.

See the upstream technical rules and skills in AGENTS.md. Use the fork and the organization's designated issue tracker when the upstream contribution guides describe claiming a topic, selecting a PR destination or reporting progress. The upstream licensing, geometry, file-format, test, UI-kit and accessibility requirements still apply. An authorized fork rebrand follows the upstream brand license and its own issue scope.
