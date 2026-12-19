# Flowbase

Staff mobile app for company workspaces: attendance, leave, wallet, tasks, profile, and notifications.

## Stack

- Flutter + Cubit (feature-first)
- Dio / Retrofit API client
- Mock API enabled outside release builds (`USE_MOCK_API`)

## Run

```bash
flutter pub get
flutter run
```

Production API:

```bash
flutter run \
  --dart-define=API_BASE_URL=https://YOUR_API/api \
  --dart-define=USE_MOCK_API=false
```

## IDs

| Platform | ID |
| --- | --- |
| Android | `com.flowbase.app` |
| iOS | `com.flowbase.app` |
| Version | `1.0.0+1` |

## Store release

See [docs/STORE_RELEASE.md](docs/STORE_RELEASE.md) for App Store / Google Play checklist, signing, and screenshot sizes.

## Docs

- [docs/mobile-api-handoff.md](docs/mobile-api-handoff.md) — mobile API contract
- [docs/STORE_RELEASE.md](docs/STORE_RELEASE.md) — store submission guide
