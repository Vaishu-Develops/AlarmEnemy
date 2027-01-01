# System Architecture: AlarmEnemy

## 1. High-Level Stack
- **Mobile Client:** Flutter (Android-first)
- **Local Alarm Engine:** `android_alarm_manager_plus` + native Android `AlarmManager` (`setExactAndAllowWhileIdle`) + Foreground Service for full-screen intent & max-volume audio override.
- **Backend / Realtime:** Supabase (Auth, Postgres, Realtime, Storage for 5s Voice Taunts)
- **Push Notifications:** Firebase Cloud Messaging (FCM) high-priority data messages to wake device and sync remote Enemy alarm schedules.
- **Payments:** Google Play Billing (via `in_app_purchase` / RevenueCat) for ₹79/mo & ₹299/yr Pro subscriptions.

## 2. Data Flow: Remote Enemy Alarm
1. **Enemy** sets an alarm for **Target** (time, challenge type, optional 5s voice taunt).
2. Client uploads voice taunt (if Pro) to Supabase Storage (`voice-taunts/{alarm_id}.m4a`).
3. Supabase Edge Function inserts row into `alarms` table and dispatches a **high-priority FCM data payload** to Target's device.
4. Target's Android background handler receives FCM, downloads the `.m4a` taunt locally, and schedules an exact native alarm via `android_alarm_manager_plus`.
5. At trigger time, Android launches the full-screen **Ringing Activity** over the lock screen, forces media/alarm stream volume to max, and starts the 3-minute **Auto-Call Snitch** timer.

## 3. Core Database Schema (Supabase Postgres)
- `users`: `id`, `phone_or_email`, `display_name`, `fcm_token`, `is_pro`, `created_at`
- `friendships`: `id`, `user_a`, `user_b`, `status` (`pending` | `active`), `created_at`
- `alarms`: `id`, `creator_id`, `target_id`, `trigger_at`, `challenge_type` (`math` | `photo`), `voice_taunt_url`, `status` (`scheduled` | `ringing` | `dismissed` | `snitched`)

## 4. Production Backend & Security (Supabase)
- **Row-Level Security (RLS):**
  - `alarms`: Users can `SELECT` alarms where `auth.uid() IN (creator_id, target_id)`. Only `creator_id` can `INSERT`; only `target_id` can `UPDATE` `status` to `dismissed`.
  - `friendships`: Users can only read/insert rows involving their own `auth.uid()`.
- **Indexes:** Composite index on `alarms (target_id, status, trigger_at)` for instant dashboard queries.
- **Reliability:** FCM messages use `android: { priority: "high" }` with `data`-only payloads so the Flutter background isolate wakes even when the app is killed.

## 5. Performance & Anti-Jank Architecture (Zero Hanging)
- **Off-Main-Thread Processing:**
  - All JSON parsing, `.m4a` audio downloads, and ML Kit / TFLite Photo Proof inference run in **Dart Isolates** (`compute()`), keeping the UI thread locked at 60/120 FPS.
- **Pre-Caching:** Voice taunts are downloaded and cached to local app storage *when the FCM arrives*, never at alarm ring time.
- **Widget Optimization:**
  - Use `const` constructors everywhere.
  - Wrap pulsing Rive/Shader alarm rings in `RepaintBoundary` so the 60fps glow doesn't force full-screen repaints.
  - Dispose `CameraController` and `AudioPlayer` immediately on dismiss to prevent memory leaks.

## 6. Google Play Store Compliance (Zero-Rejection Rules)
1. **Exact Alarms & Full-Screen Intent:** Declare **"Alarm / Clock"** as the core app category in Play Console to justify `USE_EXACT_ALARM` / `SCHEDULE_EXACT_ALARM` and `USE_FULL_SCREEN_INTENT` (Android 14+).
2. **Auto-Call Snitch:** **NEVER** request `CALL_PHONE` or attempt silent background dialing (Play Store rejects non-dialer apps). Implement Snitch via high-priority FCM push/ring notification to the Enemy's device (or explicit `tel:` intent on user tap).
3. **In-App Subscriptions:** All Pro plans (`₹79/mo`, `₹299/yr`) **MUST** use **Google Play Billing** (which supports UPI in India). Never use external payment gateways or webviews inside the app.
4. **Data Safety & Permissions:** Explicitly disclose Camera (on-device Photo Proof) and Microphone (5s Voice Taunts) in Play Console Data Safety.

## 7. Cost-Efficiency & Scaling
- **On-Device AI:** Photo Proof uses `google_mlkit_image_labeling` locally (₹0 cloud inference cost).
- **Storage Hygiene:** Delete `.m4a` voice taunt files from Supabase Storage immediately after `status = 'dismissed'` to keep storage near zero.
