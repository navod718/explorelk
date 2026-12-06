# 04 — UI/UX Design (Working Notes)

> **Status:** Theme, 2-tab `HomeShell`, `DestinationCard`, `ExploreScreen`, `DestinationDetailsScreen` (with `Save Place`), `MyPlacesScreen`, `AddEditPlaceScreen`, and 8 licensed local images (`assets/images/`) are implemented; **`TravelSummaryScreen` remains a temporary placeholder**.

## 1. Visual Style & Theme
- **Design System:** Material 3, Light Theme only.
- **Style:** Clean, modern, nature-inspired Sri Lankan travel aesthetic.
- **Animations:** No custom animations (standard Material transitions only).
- **Images:** Locally bundled, appropriately licensed Sri Lankan destination images (so catalogue images work 100% offline).

## 2. Colour Palette Evaluation
Proposed palette:
- **Primary:** `#125D4D` (Deep Forest/Emerald Green)
- **Secondary:** `#A6D4A7` (Soft Sage Green)
- **Accent:** `#EFC477` (Warm Sand/Gold)
- **Background:** `#F9FAF6` (Warm Off-White)
- **Main Text:** `#193C30` (Dark Pine Green)

### Accessibility & Contrast Review
- `#193C30` (Main Text) and `#125D4D` (Primary) on `#F9FAF6` (Background) provide strong, readable contrast for headings, body text, and primary buttons (with white `#FFFFFF` text on `#125D4D` buttons).
- **Important Caution:** `#A6D4A7` (Secondary) and `#EFC477` (Accent) are light/pastel tones. **Do not place white text on them** and **do not use them for small body text**. Use them for card highlights, category chip backgrounds, or progress bar tracks with `#193C30` dark text on top.
- **Semantic States:** Use standard Material error red (e.g., `#B3261E`) for validation/error messages so errors are unmistakable.

## 3. Navigation Structure
- **Bottom Navigation Bar (2 Tabs):**
  1. `Explore` (Tab 1)
  2. `My Places` (Tab 2)
- **Secondary Navigation (Push Routes):**
  - `Explore` → `Destination Details`
  - `My Places` → `Add/Edit Place` (via `+` FAB or Edit action)
  - `My Places` → `Travel Summary` (via summary button/card in app bar or header)

## 4. Planned Custom UI Component
To meet the coursework requirement for at least one meaningful custom-developed UI component:
- **`DestinationCard`** (custom reusable widget): Displays rounded image thumbnail, destination title, location subtitle, category badge, and optional visit-status/save indicator with consistent padding and Material 3 styling.

## 5. UI States
Every data-driven screen will handle:
- **Loading state:** Centered progress indicator.
- **Empty state:** Friendly icon + short explanation + next action (e.g., "No saved places yet — tap + to add one").
- **Error state:** Clear non-technical message + Retry action where applicable.

## 6. Conceptual Wireframes *(For Student Review)*

```text
[1. Explore (Tab 1)]                [2. My Places (Tab 2)]
+-----------------------------+     +-----------------------------+
| ExploreLK                   |     | My Places       [Summary]   |
+-----------------------------+     +-----------------------------+
| [ Search destinations...  ] |     | [All] [To Visit] [Visited]  |
+-----------------------------+     +-----------------------------+
| [All][Beach][Heritage][...] |     | +-------------------------+ |
+-----------------------------+     | | Sigiriya     [Visited]  | |
| +-------------------------+ |     | | Matale  •  Edit | Del   | |
| | [Photo]                 | |     | +-------------------------+ |
| | Ella Rock               | |     | +-------------------------+ |
| | Badulla  •  Nature      | |     | | Galle Fort   [To Visit] | |
| +-------------------------+ |     | | Galle   •  Edit | Del   | |
| +-------------------------+ |     | +-------------------------+ |
| | [Photo]                 | |     |                         (+) |
| | Mirissa Beach           | |     +-----------------------------+
| | Matara   •  Beach       | |     | [Explore]   [My Places*]    |
| +-------------------------+ |     +-----------------------------+
+-----------------------------+
| [Explore*]    [My Places]   |
+-----------------------------+

[3. Destination Details]            [4. Add / Edit Place]
+-----------------------------+     +-----------------------------+
| <-  Destination Details     |     | <-  Add Place / Edit Place  |
+-----------------------------+     +-----------------------------+
| [   Large Destination     ] |     | Place Name *                |
| [         Photo           ] |     | [_________________________] |
|                             |     | Location *                  |
| Sigiriya Rock Fortress      |     | [_________________________] |
| Matale • [Heritage]         |     | Category *                  |
|                             |     | [ Heritage             v ]  |
| Description text about the  |     | Notes                       |
| destination...              |     | [_________________________] |
|                             |     | [x] Mark as Visited         |
| [   Save to My Places     ] |     |                             |
+-----------------------------+     | [      Save Place        ]  |
                                    +-----------------------------+

[5. Travel Summary]
+-----------------------------+
| <-  Travel Summary          |
+-----------------------------+
| Overall Progress            |
| [========------] 60%        |
|                             |
| [Total: 5] [Visited: 3]     |
| [Remaining: 2]              |
|                             |
| By Category                 |
| - Heritage: 2               |
| - Beach: 2                  |
| - Nature: 1                 |
+-----------------------------+
```
