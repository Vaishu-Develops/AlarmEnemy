# Design System: AlarmEnemy

**Aesthetic Direction:** *Tactile Futuristic Monolith* (inspired by Teenage Engineering, Nothing OS, and Swiss industrial instruments).  
Zero generic AI-slop cards, zero cliché gold/cyan gradients. Crisp 1px hairlines, asymmetric modular blocks, tabular numerals, and high-contrast monochrome surfaces with razor-sharp **Signal Vermilion** & **Phosphor Lime** telemetry.

---

## 1. Design & Motion Stack
- **Design Checks:** **Impeccable** (`npx impeccable doctor --json`)
- **Motion & Art Direction:** **Genjutsu** (`https://genjutsu.athevon.dev/`)
- **Design Tokens:** **Astryx** (`@astryxdesign/core`, `@astryxdesign/theme-neutral`, `@stylexjs/stylex`)
- **Open-Source UI Inspiration & Blocks:**
  - **Bencho** (`https://bencho.dev/blocks`)
  - **ThreeUI** (`https://threeui.com/browse?sort=recent`)

---

## 2. Color Palette (Signal Monolith)

| Token | Hex | Role |
| :--- | :--- | :--- |
| `--bg-carbon` | `#0A0A0B` | Primary matte carbon canvas |
| `--bg-concrete` | `#141416` | Modular instrument blocks |
| `--bg-graphite` | `#1E1E22` | Pressed / elevated surfaces |
| `--border-hairline` | `#2C2C32` | 1px industrial grid dividers |
| `--text-bone` | `#F2F2EF` | Primary high-contrast text |
| `--text-ash` | `#7A7A85` | Telemetry labels & metadata |
| `--signal-vermilion` | `#FF3B00` | Ringing alarm, Snitch countdown, primary action |
| `--phosphor-lime` | `#C8FF00` | Active Enemy link, armed state, verified |

## 3. Typography
- **Display / Clock Numerals:** `JetBrains Mono` (tabular-nums, tight tracking `-0.04em`)
- **UI / Labels:** `Space Grotesk` (uppercase micro-labels with `1.6px` tracking)
