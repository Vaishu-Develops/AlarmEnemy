# API & Realtime Specification: AlarmEnemy

Base URL: `https://<project-ref>.supabase.co/functions/v1`

## 1. Authentication
All endpoints require `Authorization: Bearer <supabase_jwt>`.

## 2. Endpoints

### `POST /pair-enemy`
Pair with a friend using an invite code.
- **Body:** `{ "invite_code": "ENEMY-8492" }`
- **Response (`200`):** `{ "friendship_id": "uuid", "enemy": { "id": "uuid", "display_name": "Rahul" } }`
- **Errors:** `403` if Free tier user already has 1 active Enemy.

### `POST /alarms/schedule`
Schedule an alarm on an Enemy's device.
- **Body:**
  ```json
  {
    "target_id": "uuid",
    "trigger_at": "2026-12-20T05:30:00+05:30",
    "challenge_type": "math",
    "voice_taunt_path": "voice-taunts/abc.m4a"
  }
  ```
- **Response (`201`):** `{ "alarm_id": "uuid", "fcm_dispatched": true }`

### `POST /alarms/{id}/dismiss`
Mark an alarm as dismissed after passing the challenge.
- **Body:** `{ "challenge_type": "photo", "proof_verified": true, "dismissed_at": "..." }`
- **Response (`200`):** `{ "status": "dismissed" }`

### `POST /alarms/{id}/snitch`
Triggered automatically at T+3 minutes if alarm is still ringing (Pro only).
- **Response (`200`):** `{ "snitch_sent": true, "notified_enemy_id": "uuid" }`
