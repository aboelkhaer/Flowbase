# Store screenshots to capture

Capture these scenes on a clean demo account (mock API is fine for visuals).  
Export to the sizes listed in [../STORE_RELEASE.md](../STORE_RELEASE.md).

Suggested file names:

| # | Scene | Suggested file |
| --- | --- | --- |
| 1 | Sign in | `01-sign-in.png` |
| 2 | Home feed | `02-home.png` |
| 3 | Attendance / clock in | `03-attendance.png` |
| 4 | Leave balances + requests | `04-leave.png` |
| 5 | Wallet | `05-wallet.png` |
| 6 | More modules | `06-more.png` |
| 7 | Profile | `07-profile.png` |
| 8 | Notifications | `08-notifications.png` |

Also produce:

- Play **feature graphic**: `feature-graphic-1024x500.png`
- Play **high-res icon**: `play-icon-512.png`
- App Store **1024 icon**: replace iOS `Icon-App-1024x1024@1x.png` with final brand art

## Capture commands

```bash
# iPhone (App Store 6.7")
flutter run -d "iPhone 16 Pro Max" --dart-define=USE_MOCK_API=true
# Simulator → Cmd+S

# Android phone (Play)
flutter run -d emulator-5554 --dart-define=USE_MOCK_API=true
```

Drop finished exports into this folder before uploading to the consoles.
