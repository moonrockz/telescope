## ADDED Requirements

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
