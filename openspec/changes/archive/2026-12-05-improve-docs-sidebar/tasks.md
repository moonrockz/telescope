# Tasks

## 1. Restyle the docs sidebar and prove it in a browser and a fresh consumer

Bead: none (the owner chose to track this change without beads)

Acceptance: the sidebar meets the site-presentation delta in light and dark
themes at 1280 and 390 CSS pixels, with and without JavaScript; nav markup,
routes and ordering are unchanged.

- [x] 1.1 Replace the sidebar indent, label, row, current, hover and focus rules with depth-driven CSS; keep the heading rail rules and theme tokens; regenerate the embedded shell assets.
- [x] 1.2 Make the sidebar sticky with its own scroll from 900px and a bounded scroll box below it; add the island that scrolls the current link into view inside the sidebar.
- [x] 1.3 Add a nested fixture directory without READMEs and browser tests for depth styling, indents, current-link reveal, sticky position and no-JS narrow navigation.
- [x] 1.4 Pass format, setup, strict OpenSpec, `mise run check`, browser tests and the prepared fresh-consumer qualification in CI; check Moon-Lander's built site visually and record before and after notes in the pull request.

## 2. Publish the approved patch and verify adoption

Bead: none (the owner chose to track this change without beads)

Acceptance: a real 0.7.1 release, published through the owner-approved
workflow, installs in a fresh consumer and renders the new sidebar.

- [x] 2.1 Prepare a 0.7.1 patch release PR and qualify it; request owner approval for the exact source and version before publication.
- [x] 2.2 Publish through the owner-approved Actions workflow and record real package, archive and qualification evidence.
- [x] 2.3 Verify an actual published consumer and record its version, dependency source and evidence links before Moon-Lander adopts it.

Evidence: [Telescope 0.7.1 release notes](../../../../docs/release/0.7.1.md) and
[publication metadata](../../../../docs/release/publication-0.7.1.json). The Linux
x64 public consumer passed in the publication job. The independent macOS arm64
public consumer has not run yet; the macOS qualifier passed on the exact source
before publication. The browser suite proved the sidebar on that source, and the
public library and CLI archives carry the same sidebar assets.

## Workflow follow-up

- Archive this change in the final publication-evidence pull request.
- After merge, close each story with its PR and merge SHA, close the finished epic and sync this repository's tracker.
