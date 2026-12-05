# Changelog

## 0.7.1, 2026-12-05

- Restyle the docs sidebar: each nesting level indents by one step with a guide line, sub-directory labels are headings inside their parent, rows have even padding, and long names wrap.
- Show the current page with an accent background and mark; give hover and keyboard focus visible states, with forced-colors and reduced-motion support.
- Make the sidebar sticky with its own scroll from 900px, and a bounded scroll box below that width, so the article starts near the top on a phone.
- Scroll the current link into view inside the sidebar with a small island; without JavaScript the sidebar still works.

Owner-approved Actions publication and the clean Linux public consumer passed.
The macOS public consumer has not run yet.
See [release evidence](docs/release/0.7.1.md).

## 0.7.0, 2026-12-01

- Require MoonBit 1.0.0-rc1 (`1.0.0-rc1+3c0520448`) or later; 0.10.20 and older are no longer supported.
- Derived `from_json` implementations take `@json.DecodeContext` instead of `@json.JsonPath`.
- Update `moonbitlang/async` to 0.22.11, `moonbit-community/toml` to 0.5.2, `moonbit-community/rabbita` to 0.17.2, `moonbit-community/cmark` to 0.4.17 and `moonrockz/expect` to 0.8.0; remove the unused `moonbitlang/x`.
- Replace the deprecated `@sys.exit` with `@env.exit` in the CLI.

Owner-approved Actions publication and clean Linux/macOS public consumers passed.
See [release evidence](docs/release/0.7.0.md).

## 0.6.0, 2026-11-07

- Require MoonBit 0.10.20 (`0.10.20+65efd5b93`) or later; 0.10.18 and older are no longer supported.
- Fix the search and version-switcher islands on MoonBit 0.10.20: JavaScript arrays now cross the FFI as `FixedArray`, because a MoonBit `Array` is no longer a raw JavaScript array on the js target.
- Support the 0.10.20 `moon doc` format, where `Json` links to `moonbitlang/core/json`.
- Protect native host staging cleanup and output rollback from cancellation.
- Check the shared OpenSpec schema with the pinned `mission-control-tools` CLI in CI.

Owner-approved Actions publication and clean Linux/macOS public consumers passed.
See [release evidence](docs/release/0.6.0.md).

## 0.5.1, 2026-10-29

- Fix native Windows drive and UNC canonical paths, containment and sibling staging.
- Qualify native host builds, output checks, assembly and loopback preview on Windows.
- Require Windows host qualification before publication alongside Linux/macOS distribution checks.
- Install fresh macOS tools after restored yamllint environments could not execute.

Owner-approved Actions publication and clean Linux/macOS public consumers passed.
See [release evidence](docs/release/0.5.1.md).

## 0.5.0, candidate

- Add independent accessible Preview/Source tabs to implemented gallery index cards.
- Reuse exact declared source panels with multiple filenames, copy/download actions, safe escaping and no-script reading.
- Preserve mounted preview zoom/pan across tab changes, filtering and hidden viewport resize.
- Expose shared gallery styling hooks and a configurable card source scroll height.

Library and CLI candidates are prepared together. Publication requires owner
approval of the exact release SHA and version; see [candidate notes](docs/release/0.5.0.md).

## 0.4.0, 2026-10-28

- Add scoped fullscreen, bounded zoom, Fit and pointer/keyboard pan to gallery cards and detail previews.
- Provide native fullscreen and an accessible modal fallback with focus and scroll restoration.
- Document per-instance viewer themes, stable part classes and CSS custom properties.
- Add an optional local PNG/JPEG consumer adapter with sizing, background, quality, cancellation and accessible feedback. Canonical SVG stays independent of viewport state and can export offline.
- Add optional tree-relative header logo and favicon configuration.
- Fix explicit light viewer colors, applied site theme changes when storage writes fail, and modal scroll restoration near the page bottom.
- Breaking API change: direct SiteConfig literals must set header_logo, favicon and gallery_raster_adapter. Use empty strings for existing behavior; JSON configurations may omit the new keys.

Owner-approved Actions publication and fresh public installs passed on Linux x64 and macOS arm64. See [release evidence](docs/release/0.4.0.md).

## 0.2.1, 2026-10-27

- Align gallery Reset filters controls with the filter textbox and use the shared indigo fill and contrasting text in both themes.
- Keep responsive wrapping and empty-state reset controls consistent.

Linux x64 and macOS arm64 real public installation passed. See
[release evidence](docs/release/0.2.1.md).

## 0.2.0, 2026-10-27

- Align the shared light and dark defaults with Smithy's indigo and cool neutral palette.
- Present gallery examples as responsive preview cards with local family and text filtering.
- Add accessible Preview and Source inspection, source copying and explicit downloads.
- Preserve manifest version 1, stable routes, artifact bytes and static content without JavaScript.
- Add an optional source-text input to the pure gallery planner; the native host supplies verified text.
- Preserve download-only source files during checks while retaining validation of active resources.
- Replace the local CLI atomically so rebuilding does not invalidate a running macOS preview.

Linux x64 and macOS arm64 clean public installation passed. See
[release evidence](docs/release/0.2.0.md).

## 0.1.1, 2026-10-27

- Show the enabled gallery in shared navigation, with the correct current link.
- Group gallery examples by family, link details back to their family and offer
  explicit downloads for light and dark SVG previews.
- Restore latest-tree canonical links during supplied-tree assembly when the
  corresponding released page exists, preserving authored canonical links.
- Retain actual 0.1.0 publication and clean published-install evidence.

## 0.1.0, 2026-10-27

- Extract generic configuration, content facts, Rabbita views, navigation,
  articles, feeds and browser islands from the attributed reference sites.
- Add the native build/check/serve/assemble CLI, staged output promotion,
  contained file handling and human/JSON diagnostics.
- Add explicit extension registration, supplied gallery artifacts, optional
  MoonBit API metadata and offline version-tree assembly.
- Package one library and matching relocatable CLI archives, with isolated
  candidate-consumer qualification and an owner-gated Actions release workflow.

Linux x64 and macOS arm64 clean published installation passed.
No consumer domain engines are distributed. Reviewed repository HTML is trusted
input; this release is not an untrusted-upload service.
