
# Decades Wearable Sandbox – Spike API (Flutter SDK)

A minimal, **downloadable** Flutter starter to test wearable integrations using the **Spike** Flutter SDK.

- Flutter (iOS/Android)
- Spike API (Flutter SDK)
- No Supabase (you asked to use the Flutter SDK directly)

**Spike SDK setup guide:** https://docs.spikeapi.com/sdk-docs/flutter/setup-guide

---

## What this includes

- Flutter UI scaffold
- `SpikeService` wrapper using a `MethodChannel` to decouple app code from the SDK binding
- Example flows: initialize → connect provider → fetch daily summary
- `.env.example` for keys (loaded with `flutter_dotenv`)
- CI sample (analyze on push/PR)

> ⚠️ You still need to add the official **Spike Flutter SDK** per the docs and wire the native methods to the `MethodChannel` names used here, or replace the wrapper with the SDK's official Dart API once linked.

---

## Quick Start

1. **Install Flutter** and platform tooling (Android Studio/Xcode).
2. **Clone** this repo.
   ```bash
   git clone https://github.com/your-org/decades_wearable_spike_sandbox.git
   cd decades_wearable_spike_sandbox
   ```
3. **Environment variables**
   ```bash
   cp .env.example .env
   # Fill:
   # SPIKE_API_KEY=...
   # SPIKE_PROJECT_ID=...
   ```
4. **Add Spike SDK**
   Follow: https://docs.spikeapi.com/sdk-docs/flutter/setup-guide
   - Add the dependency
   - iOS: configure entitlements/capabilities
   - Android: configure Gradle/settings and required permissions
5. **Wire the SDK**
   - Option A: Replace `SpikeService` calls with the SDK's Dart API.
   - Option B: Implement native method handlers to match the `MethodChannel` names defined in `SpikeService` (`spike_flutter_bridge`), mapping to the SDK methods.
6. **Run**
   ```bash
   flutter pub get
   flutter run
   ```

---

## MethodChannel contract (if using bridge)

Channel: `spike_flutter_bridge`

Methods:
- `initialize` → args: `{ apiKey, projectId }`
- `connectSource` → args: `{ provider }`
- `getDailySummary` → args: `{ userId, startDate, endDate }` → returns JSON

You can adjust these names to the official SDK's methods if it exposes pure Dart APIs.

---

## Screens

- **Login** (stub) → continue
- **Home** → connect / fetch
- **Connect** → call `connectSource`
- **Daily Data** → call `getDailySummary` and render JSON

> This is a sandbox for testing; not for production.

---

## Environment Variables

```
SPIKE_API_KEY=your_spike_api_key
SPIKE_PROJECT_ID=your_spike_project_id
```

---

## CI

`.github/workflows/flutter.yml` runs analyze on push/PR.

---

## License

MIT
# decades-spike-api-sandbox
