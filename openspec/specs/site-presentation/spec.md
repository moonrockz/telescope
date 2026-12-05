# site-presentation Specification

## Purpose
Provide a configurable static project site presentation that remains useful
without browser scripting and adds optional controls where they help readers.

## Requirements

### Requirement: Project-neutral static shell
The toolkit SHALL render landing, documentation, article and extension pages with consumer metadata, branding, navigation and footer content, without importing consumer domain engines.

#### Scenario: Unrelated project
- **WHEN** a fresh consumer supplies a different project name, links and landing content
- **THEN** the generated shell contains that project's identity
- **AND** Smithy, Morphir and diagrams branding is absent

### Requirement: Accessible static reading
The toolkit SHALL provide readable page content, semantic navigation, a skip link and heading links before browser scripts run.

#### Scenario: JavaScript disabled
- **WHEN** a reader opens a documentation page with scripting disabled
- **THEN** its content, navigation and table of contents remain usable
- **AND** keyboard navigation reaches the main content through the skip link

#### Scenario: Enabled gallery navigation
- **WHEN** a consumer supplies a gallery manifest
- **THEN** the shared header links to that tree's gallery from landing, docs, articles and API pages
- **AND** gallery index and detail pages identify Gallery as the current primary link

### Requirement: Per-tree search
The toolkit SHALL build a deterministic local search index from published pages and enabled API content, with results limited to the current version tree.

#### Scenario: Search on an older version
- **WHEN** the reader searches under `/diagrams.mbt/v/0.2/`
- **THEN** results link to that tree's documents and API items
- **AND** draft, development and other-version content is absent

### Requirement: Theme selection
The toolkit SHALL support light, dark and system themes, apply a stored explicit preference before the first styled paint, and retain readable defaults when storage is unavailable.

#### Scenario: Stored theme with denied storage
- **WHEN** a reader first uses a stored dark preference and later opens a page where storage access throws
- **THEN** the first page applies dark mode before its styled content appears
- **AND** the second page remains readable using the system default without a script failure stopping other controls

### Requirement: Optional browser islands
The toolkit SHALL load only configured browser controls and page-specific extension assets, without requiring a whole-site client application.

#### Scenario: Page-specific workbench
- **WHEN** a consumer registers a workbench script for one route
- **THEN** that route contains its mount point and script
- **AND** ordinary documentation pages do not load the workbench assets

### Requirement: Articles and feeds
The toolkit SHALL render dated articles and a feed using configured metadata and deployment URLs, excluding drafts in release builds.

#### Scenario: Release feed
- **WHEN** a release build includes one published article and one draft
- **THEN** the article index and feed contain only the published article
- **AND** its feed URL uses the configured canonical site URL

### Requirement: Smithy-aligned default palette

The default shell SHALL use Smithy's indigo accents and cool neutral light and dark surfaces across landing, docs, articles, API and gallery pages. Explicit light and dark selection and system fallback MUST use the same palette mapping. Text, controls and focus indicators MUST retain accessible contrast.

#### Scenario: Default palette across page types

- **WHEN** an uncustomized consumer builds landing, docs, article, API and gallery pages
- **THEN** light mode uses background `#f9fafb`, surface `#ffffff`, text `#111827` and accent `#4f46e5`
- **AND** dark mode uses background `#0f1014`, surface `#17181f`, text `#e5e7eb` and accent `#a5b4fc`
- **AND** normal text meets a contrast ratio of at least 4.5:1 and essential control boundaries and focus indicators meet at least 3:1 against adjacent surfaces

#### Scenario: Explicit theme overrides the operating system

- **WHEN** a reader selects light mode on a dark system or dark mode on a light system
- **THEN** all default shell colors use the selected palette before the first styled paint
- **AND** denied preference storage retains a readable system palette without breaking other controls

### Requirement: Gallery browse controls

An enabled gallery SHALL offer local text filtering and family selection as progressive enhancements. Filtering MUST combine the selected family with a case-insensitive match on title, family and description. It SHALL report the number of matches and offer a clear reset when no examples match. Core example links MUST work without these controls.

#### Scenario: Combine family and text

- **WHEN** a reader selects a family and enters text in the gallery filter
- **THEN** only matching cards in that family remain visible
- **AND** a result count is announced without moving keyboard focus
- **AND** no network search or renderer execution is required

#### Scenario: No matches

- **WHEN** no card matches the active filters
- **THEN** a visible empty state provides an accessible reset action

#### Scenario: No JavaScript

- **WHEN** JavaScript is unavailable
- **THEN** all cards, family anchors and detail links remain available, with no inactive filtering controls

### Requirement: Accessible gallery inspection controls

Enhanced example pages SHALL offer keyboard-operable Preview and Source controls with correct selected state and focus behavior. The Source view SHALL show the supplied text and provide copy and download actions. Without JavaScript both preview and source content MUST remain available. Clipboard denial MUST leave selectable source and downloads usable.

#### Scenario: Inspect and copy a source with the keyboard

- **WHEN** a reader uses the keyboard to switch between Preview and Source
- **THEN** the selected control and panel are identified programmatically and arrow keys follow the tab order
- **AND** the source text and download match the supplied artifact
- **AND** copy succeeds with feedback or leaves a clear fallback when clipboard access fails

#### Scenario: Static and narrow example inspection

- **WHEN** scripting is disabled or the viewport narrows to 360 CSS pixels
- **THEN** the preview, source, scope statement and downloads remain reachable
- **AND** page controls do not require horizontal page scrolling
- **AND** any motion respects the reader's reduced-motion preference

### Requirement: Consumer brand assets

Site configuration SHALL accept optional normalized local output paths for a header logo and favicon. The shared shell SHALL resolve them within the active deployment and version tree. Invalid paths SHALL give configuration diagnostics and absent settings SHALL retain the text brand.

#### Scenario: Versioned brand

- **WHEN** a consumer supplies logo and favicon paths and builds root and next trees
- **THEN** header and favicon URLs resolve inside the respective base paths
- **AND** a consumer without these fields retains its existing text header

### Requirement: Independent gallery index inspection

Implemented gallery index cards SHALL provide independent accessible Preview/Source tabs with unique relationships. Source SHALL offer labeled filename selection, exact escaped text when available, copy and download actions. Tabs SHALL retain mounted preview state. Without scripting both sections SHALL remain readable. Planned entries SHALL retain their explicit placeholder.

#### Scenario: Independent keyboard inspection

- **WHEN** a reader selects Source on one index card with click, arrows, Home or End
- **THEN** only that card changes selected panel with correct tab roles, relationships and roving focus
- **AND** returning to Preview preserves its viewer instance, zoom and pan
- **AND** each card retains its selected filename across tabs and filters
- **AND** filtering, detail links, fullscreen and export remain usable

#### Scenario: Multiple exact declared sources

- **WHEN** a card declares multiple sources containing whitespace, markup, quotes and literal URLs
- **THEN** each file is labeled and its text and copy match the supplied source exactly
- **AND** source text cannot execute markup or change version-tree URLs
- **AND** unavailable inline source retains an explicit message and labeled artifact download
- **AND** clipboard denial leaves selection and download available

#### Scenario: Static source and responsive themes

- **WHEN** JavaScript is disabled or either theme is viewed at 360, 768 or 1440 CSS pixels
- **THEN** source and preview remain reachable without horizontal page scrolling
- **AND** wide source scrolls within its own panel
- **AND** shared styling hooks support consumer customization

### Requirement: Docs sidebar nesting

The docs sidebar SHALL indent each nav depth further than its parent depth,
with no depth limit in the generated markup, and SHALL show nested levels with
a visual guide. A directory label below depth 0 MUST be styled as a heading
inside its parent, distinct from group labels and top-level directory labels.

#### Scenario: Nested directory without a README

- **WHEN** a docs page sits two directories deep below directories without a README
- **THEN** the top-level directory label keeps the group style
- **AND** the nested directory label is a normal-case heading indented below it
- **AND** the page link is indented one step further

### Requirement: Docs sidebar rows and current page

Sidebar links SHALL be rows whose wrapped lines align with their own text
start. The current page MUST be marked by more than font weight, and hover and
keyboard focus MUST be visible. Sidebar text and focus indicators MUST keep the
contrast of the default palette in light and dark themes.

#### Scenario: Current page

- **WHEN** a reader opens a docs page
- **THEN** its sidebar link has `aria-current="page"` and a row background and accent color

#### Scenario: Long titles and keyboard focus

- **WHEN** a sidebar title wraps or a reader moves through the sidebar with the keyboard
- **THEN** wrapped lines align under the start of the title without horizontal page scrolling
- **AND** the focused link shows an accent focus indicator that the sidebar does not clip

### Requirement: Docs sidebar position

On wide screens the docs sidebar SHALL stay in view while the page scrolls and
SHALL scroll by itself when it is taller than the viewport. On narrow screens it
SHALL occupy a bounded box above the page content. Both MUST work without
JavaScript. When JavaScript runs, the sidebar SHALL scroll, without scrolling
the page, so the current page's link is in view.

#### Scenario: Long page on a wide screen

- **WHEN** a reader scrolls far down a long docs page at a width of 900 CSS pixels or more
- **THEN** the sidebar stays in the viewport
- **AND** a sidebar taller than the viewport scrolls within its own box

#### Scenario: Deep page in a long nav

- **WHEN** a reader opens a page whose link is below the visible part of the sidebar
- **THEN** the sidebar scrolls to show that link and the page stays at its top

#### Scenario: Narrow screen without JavaScript

- **WHEN** scripting is disabled and the viewport is narrower than 900 CSS pixels
- **THEN** the sidebar links remain usable in a box of bounded height
- **AND** the page content starts below that box without horizontal page scrolling
