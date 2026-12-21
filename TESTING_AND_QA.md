# Testing & QA Plan: AlarmEnemy

## 1. Critical Android Reliability Tests
- **Doze Mode & Lock Screen:** Verify alarm fires on time when device is locked and idle for 4+ hours (`adb shell dumpsys deviceidle force-idle`).
- **Force-Close Recovery:** Verify `BootReceiver` / `android_alarm_manager_plus` reschedules alarms after device reboot.
- **Volume Override:** Confirm alarm audio plays at max alarm stream volume even if media/ringer is muted.
- **OEM Battery Matrix:** Test on Xiaomi (MIUI/HyperOS), Realme, OnePlus, and Samsung devices with battery optimization prompt flow.

## 2. Feature & Paywall QA
- **Free Tier Limit:** Attempting to pair a 2nd Enemy triggers the Pro paywall.
- **Voice Taunt:** 5-second `.m4a` uploads, downloads via FCM background handler, and loops cleanly on ring.
- **Photo Proof:** Rejects pitch-black/covered camera frames and gallery uploads (live camera only).
- **Auto-Call Snitch:** Fires reliably at `T+180s` if alarm remains in `ringing` state.
