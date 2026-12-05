# Proposal

## Why

Moon-Lander's site shows that the docs sidebar does not scale to a large tree.
Indents of 12 and 24 pixels hide the hierarchy, a nested directory without a
README looks like a new top-level group, deeper rows get no indent at all, the
current page is marked only by font weight, and the 2000-pixel nav scrolls away
on long pages. On a narrow screen the whole nav sits above the page content.

## What Changes

- Indent every nav depth by a fixed step and draw a guide line for each nested
  level, without a depth limit in the markup.
- Style a nested directory label as a plain heading inside its parent, and keep
  the uppercase style for groups and top-level directories.
- Render links as block rows with consistent padding, hanging wrapped lines,
  a hover background, a visible current-page marker and an inset focus ring.
- Keep the sidebar in view on wide screens with its own scroll, like the
  heading rail, and bound it to a short scroll box on narrow screens.
- When JavaScript runs, scroll the sidebar, not the page, so the current link
  is in view. Without JavaScript the sidebar keeps working from its top.
- Widen the sidebar column from 14rem to 16rem.

No route, ordering, configuration or nav markup changes. Theme tokens, the
Proposed badge and the heading rail stay as they are.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `site-presentation`: readable docs sidebar hierarchy and position.

## Tracking

The owner approved fixing this upstream in Telescope, opening a pull request
and a later 0.7.1 patch release. The owner chose to track this change without beads.
Publication needs separate owner approval for the exact release commit and
version.

## Impact

`pkgs/telescope/assets/site.css`, the generated `host/assets.mbt` embed, a small
islands function, browser fixtures and tests. Public MoonBit signatures, the
generated HTML of the nav and the CLI archive targets stay unchanged. Consumers
that style `.docs-sidebar` rows may need to review their overrides. Moon-Lander
adopts only a real published version.
