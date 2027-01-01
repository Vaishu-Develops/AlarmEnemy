
# Agent Guidelines: AlarmEnemy

This repository uses **Impeccable** (design checks), **Genjutsu** (`https://genjutsu.athevon.dev/`), **Astryx / StyleX** (`@astryxdesign/core`, `@stylexjs/stylex`), and open-source UI patterns from **Bencho** (`https://bencho.dev/blocks`) and **ThreeUI** (`https://threeui.com/browse?sort=recent`).

## 1. Core Conventions
- **Aesthetic:** *Tactile Futuristic Monolith* (`#0A0A0B` Matte Carbon, `#141416` Concrete, `#F2F2EF` Bone, `#FF3B00` Signal Vermilion, `#C8FF00` Phosphor Lime). No generic Material blues, no cliché gold/cyan AI slop.
- **Android-First Reliability:** Any alarm scheduling code must account for Android Doze mode (`setExactAndAllowWhileIdle`) and OEM battery optimization prompts.
- **Paywall Discipline:** Free tier = 1 Enemy + Basic Math Puzzle. Pro tier (₹79/mo, ₹299/yr) = Unlimited Enemies, Voice Taunt Alarms, Photo Proof Dismiss, Auto-Call Snitch.

## 2. Code Quality
- Keep Flutter widgets modular; separate alarm/audio services from UI.
- Never hardcode API keys or Supabase service-role secrets in client code.
- Run `npx impeccable doctor --json` after UI/design changes to verify design rules.
- **Play Store Compliance:** Never use `CALL_PHONE` for silent background dialing or external payment links for Pro subscriptions (always use Google Play Billing + FCM Snitch).
