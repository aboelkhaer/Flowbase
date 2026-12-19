# Flowbase — App Store & Google Play release guide

Current app version: **1.0.0+1** (`pubspec.yaml`)  
Application ID / Bundle ID: **`com.flowbase.app`**

---

## 1) Accounts you need

| Store | Account | Cost (approx.) |
| --- | --- | --- |
| Apple App Store | [Apple Developer Program](https://developer.apple.com/programs/) | $99 / year |
| Google Play | [Google Play Console](https://play.google.com/console/) | $25 one-time |

Also prepare:

- A public **Privacy Policy URL** (required by both stores; location + camera + photos)
- A public **Support URL** / support email
- Company / developer legal name and address
- App Store Connect users with Admin or App Manager role
- Play Console users with Release / Admin access

---

## 2) App identity (already set in this repo)

| Field | Value |
| --- | --- |
| Display name | Flowbase |
| Android `applicationId` | `com.flowbase.app` |
| iOS `PRODUCT_BUNDLE_IDENTIFIER` | `com.flowbase.app` |
| Version name | `1.0.0` |
| Build number | `1` |

Change the ID only **before** the first store upload. After publish it is permanent.

---

## 3) Permissions (declare in store forms)

The app uses:

| Permission | Why |
| --- | --- |
| Location (when in use) | Clock in / out workplace check |
| Camera | Profile + ID photos |
| Photo library | Choose profile + ID photos |
| Internet | API access |

iOS usage strings are already in `ios/Runner/Info.plist`.

---

## 4) Google Play — upload checklist

### 4.1 Create upload keystore (once)

```bash
keytool -genkey -v \
  -keystore ~/flowbase-upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias flowbase
```

Copy `android/key.properties.example` → `android/key.properties` and fill in real values.  
**Never commit** `key.properties` or `*.jks`.

### 4.2 Build the App Bundle

```bash
cd "/Users/moatz/Flutter Projects/flowbase"
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### 4.3 Play Console listing fields

- **App name:** Flowbase (≤ 30 chars)
- **Short description:** ≤ 80 chars  
  Example: `Employee attendance, leave, payroll and tasks in one app.`
- **Full description:** ≤ 4000 chars (features, who it’s for, login via company account)
- **Category:** Business / Productivity
- **Tags:** attendance, HR, leave, payroll (optional)
- **Contact email:** required
- **Privacy policy URL:** required
- **Content rating:** complete IARC questionnaire
- **Target audience:** usually 18+ (workplace app)
- **Data safety form:** declare location, photos, personal info, account data

### 4.4 Google Play screenshots (required)

Phone is mandatory. Tablet / Chromebook optional but recommended.

| Type | Count | Size guidance |
| --- | --- | --- |
| Phone | 2–8 | **1080 × 1920** or **1080 × 2340** (portrait). Min short side 320px, max long side 3840px |
| 7" tablet | optional | e.g. **1200 × 1920** |
| 10" tablet | optional | e.g. **1600 × 2560** |
| Feature graphic | 1 required | **1024 × 500** PNG/JPG |
| App icon | 1 | **512 × 512** PNG (32-bit, no alpha for Play high-res icon rules — use opaque) |

**Suggested Flowbase phone shots (capture these 6–8):**

1. Sign in
2. Home feed (attendance / leave / salary cards)
3. Attendance punch screen (clock in)
4. Leave balances + requests
5. Wallet / payslip
6. More / modules menu
7. Profile / edit profile
8. Notifications (optional)

Tips: use a real demo tenant, dark **and** light if possible (at least one consistent theme), hide debug banners, no mock “test” watermarks.

---

## 5) Apple App Store — upload checklist

### 5.1 Xcode / signing

1. Open `ios/Runner.xcworkspace` in Xcode
2. Signing & Capabilities → Team = your Apple Developer team
3. Bundle ID `com.flowbase.app` must exist in Certificates, Identifiers & Profiles
4. Enable **Automatically manage signing** for Debug/Release (or install Distribution cert + App Store profile)

Capabilities you may need later: Push Notifications (when FCM is live).

### 5.2 Build IPA

```bash
cd "/Users/moatz/Flutter Projects/flowbase"
flutter build ipa --release
```

Upload with Transporter or:

```bash
xcrun altool --upload-app --type ios -f build/ios/ipa/*.ipa \
  --apiKey YOUR_KEY --apiIssuer YOUR_ISSUER
```

Or Xcode → Product → Archive → Distribute App → App Store Connect.

### 5.3 App Store Connect listing

- **Name:** Flowbase
- **Subtitle:** ≤ 30 chars (e.g. `Work day in one place`)
- **Promotional text:** optional, changeable anytime
- **Description:** full feature list
- **Keywords:** attendance,leave,hr,payroll,employee,… (comma-separated, ≤ 100 chars)
- **Support URL** + **Marketing URL** (optional)
- **Privacy Policy URL:** required
- **Category:** Business (primary), Productivity (secondary)
- **Age rating:** complete questionnaire (location, unrestricted web? usually 4+)
- **App Privacy:** collect location, photos, contact info, identifiers as applicable
- **Review notes:** demo email/password for Apple review  
  Example from backend handoff: `sales.maadi1@demo.tenants.local` / `password` (only if that environment is reachable from the internet)

### 5.4 App Store screenshots (required)

Apple requires screenshots for each device size you support. Minimum: **iPhone 6.7"** (or current required size in App Store Connect).

| Device slot | Exact pixel size (portrait) | Need |
| --- | --- | --- |
| iPhone 6.9" / 6.7" | **1320 × 2868** or **1290 × 2796** | Required for modern iPhones |
| iPhone 6.5" | **1242 × 2688** or **1284 × 2778** | Often still required / accepted |
| iPhone 5.5" | **1242 × 2208** | If you still list older sizes |
| iPad 13" / 12.9" | **2064 × 2752** or **2048 × 2732** | Required if iPad is supported |

Current Info.plist allows iPhone + iPad orientations → plan for **iPhone + iPad** screenshots, or limit the app to iPhone only in Xcode (`TARGETED_DEVICE_FAMILY = 1`) to skip iPad shots.

**App icon:** 1024 × 1024 PNG, no alpha, no rounded corners (Apple applies mask).  
Source file already exists at `ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png` — replace with final brand art before submit.

**Same 6–8 scenes as Play**, captured on a large iPhone simulator/device.

### 5.5 How to capture screenshots quickly

```bash
# Boot a large iPhone simulator, then:
flutter run -d "iPhone 16 Pro Max" --dart-define=USE_MOCK_API=true

# In Simulator: File → Save Screen Shot
# Or Cmd+S
```

For Android emulator:

```bash
flutter run -d emulator-5554 --dart-define=USE_MOCK_API=true
# Emulator … menu → Take screenshot
```

Export/crop to the exact sizes in the tables above (use Figma, Preview, or [fastlane frameit](https://docs.fastlane.tools/actions/frameit/)).

---

## 6) Store copy you can paste

**Short description (Play, ≤80):**  
`Attendance, leave, wallet and tasks for your company workspace.`

**Subtitle (App Store, ≤30):**  
`Your work day, one place`

**Long description (draft):**  
Flowbase is the staff mobile app for your company workspace. Sign in with your work account to clock in and out with location checks, manage leave and permission requests, follow salary and wallet updates, handle tasks, and stay on top of notifications — with modules enabled by your company’s subscription.

---

## 7) Pre-submit technical checklist

- [ ] Replace default launcher icons with final brand icons (Android mipmaps + iOS AppIcon)
- [ ] Point release builds at production API (`API_BASE_URL`) and `USE_MOCK_API=false`
- [ ] Privacy policy live and linked
- [ ] Demo account for reviewers (reachable production/staging)
- [ ] Android release signed with upload keystore (`key.properties`)
- [ ] iOS Archive signed with Distribution certificate
- [ ] Bump version in `pubspec.yaml` for every store upload (`1.0.1+2`, etc.)
- [ ] Test release build on a real phone: login, punch, leave, profile photo, logout

---

## 8) Build commands summary

```bash
# Android Play Bundle
flutter build appbundle --release \
  --dart-define=API_BASE_URL=https://YOUR_API/api \
  --dart-define=USE_MOCK_API=false

# iOS App Store IPA
flutter build ipa --release \
  --dart-define=API_BASE_URL=https://YOUR_API/api \
  --dart-define=USE_MOCK_API=false
```
