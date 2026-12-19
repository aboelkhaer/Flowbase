# Flowbase architecture

Flowbase is the employee app for the multi-tenant main-manager backend. Each tenant subscribes to a set of modules (`features`), each employee has `permissions` and a `role_kind`, and the app shows only what both allow.

Clean Architecture with a feature-first layout. Each feature owns its `data`, `domain` and `presentation` layers; shared infrastructure lives in `lib/app/`. Dependencies only point inward:

```
Widget -> Cubit -> UseCase -> Repository (abstract)
                                  ^ implemented by
                    RepositoryImpl -> DataSource -> ApiServices (Retrofit) -> Dio
```

## Folders

```
lib/
├── main.dart                 Sets up DI, the Bloc observer and the saved theme, then runs App
├── app.dart                  Root widget: global ThemeCubit + SessionCubit, ScreenUtilInit,
│                             MaterialApp, and the listener that returns to sign-in when the
│                             session ends
├── exports.dart              Barrel file; import it instead of individual files
├── injection_container.dart  GetIt registrations (setupLocator)
├── app/
│   ├── access/               AppFeature (tenant module keys), AppPermissions, AppAbilities,
│   │                         RoleKind, UserAccess, AppModules (the home menu registry)
│   ├── api_services/         ApiServices: the single Retrofit contract (+ generated client)
│   ├── bloc/                 MyBlocObserver, ActionState (one-shot submit state), UiMessage
│   ├── constants/            AppColors, AppStrings, AppImages
│   ├── network/              ApiEndPoint, DioFactory, ApiMessages, ErrorHandler, Failure,
│   │                         DataSource failure map, guardRemoteCall, SessionEvents,
│   │                         lenient JSON converters (AsString, AsInt, unwrapData, ...)
│   │   ├── interceptors/     AuthInterceptor (Bearer token), SessionInterceptor (401/403),
│   │   │                     MockApiInterceptor
│   │   └── mock/             MockBackend: in-memory main-manager API for development
│   ├── services/             LocationService (geolocator), PushTokenProvider
│   ├── shared/widgets/       Buttons, fields, placeholders (loading, empty, failure), SectionCard,
│   │                         InfoRow, StatTile, StatusChip, ReviewActions, UserAvatar
│   ├── shared/functions/     Snack bar, bottom sheet, confirmation dialog, image picker,
│   │                         AppValidators, AppFormatters (API date/time formats)
│   └── utilities/            BaseUseCase/NoParams, AppRoutes/AppRouter, AppPreferences,
│                             RequestStatus, enums
└── features/<name>/
    ├── data/
    │   ├── datasources/      <name>_datasource.dart: abstract class + Impl (ApiServices or AppPreferences)
    │   ├── models/           Freezed + JSON models (*_model_response.dart, request bodies)
    │   └── repositories/     <name>_repository_impl.dart: guardRemoteCall around each call
    ├── domain/
    │   ├── repositories/     <name>_repository.dart: abstract, returns Future<Either<Failure, T>>
    │   └── usecases/         <action>_usecase.dart: implements BaseUseCase<In, Out>
    └── presentation/
        ├── cubit/            <name>_cubit.dart + <name>_state.dart (sealed Freezed union)
        ├── pages/            Screens
        └── widgets/          Feature-specific widgets
```

Features and the backend module each one needs:

| Feature | Module key | Screens |
| --- | --- | --- |
| `splash`, `authentication`, `settings`, `theme` | none | Splash, sign in, settings, change password |
| `home` | none | Today's cards and the module menu |
| `profile`, `notifications` | none (`users`) | Profile, edit profile, notifications |
| `attendance` | `attendance` | Clock in/out, breaks, overtime, my attendance and punch corrections |
| `vacations` | `attendance` | Leave policy, balance, requests, manager approvals |
| `wallet` | `salaries` | Balance, this month, daily breakdown |
| `complaints` | `complaints` | Send and track, manager review |
| `tasks` | `tasks` | Task list, details and status |
| `home` (daily target card) | `team_performance` | Reason for a missed daily target |
| `fitexpert` | `fitexpert` | Program sync (management) |

## Access control

`UserModel.access` combines the three inputs from the backend into a `UserAccess`:

- `features`: the tenant's modules. A module whose key is missing is never shown. Keys the app doesn't know are ignored.
- `permissions`: the employee's Spatie permissions, such as `read_attendances`. A module that needs one is hidden without it, except for admins (`role_kind: admin`).
- `role_kind`: `agent`, `manager` or `admin`. Review screens (leave approvals, complaints review, FitExpert sync) are for `manager` and `admin`.
- `can`: per-action abilities for tasks (`read_tasks`, `update_tasks`).

`AppModules.all` lists every mobile module with its route, feature, permission and role. Modules open from home via the **All tools** sheet (`AppModules.visibleSections(access)`), so adding a module means adding one entry there. Modules the guide lists as not on mobile yet, and `transactions`, have no entry.

Home itself is a universal employee feed from `/home-profile` (company, alerts, holidays, delays, salary) — not KPI percentages. Feed blocks stay hidden when null or when the tenant lacks the matching feature (`attendance` for delays, `salaries` for salary). The features come from three places, and the newest one wins: the login response, `/permission` (on every cold start and pull-to-refresh) and `/home-profile` (every home load).

## Session and errors

`SessionInterceptor` watches every response and reports to `SessionEvents`. The global `SessionCubit` reacts:

| Response | Meaning | What happens |
| --- | --- | --- |
| 401 on a call that sent a token | Token revoked or expired | Session cleared, back to sign in with "session expired" |
| 403 `Your account is deactivated` | Account disabled | Session cleared, back to sign in with that message |
| 403 `This feature is not enabled for your tenant.` | Cached features are stale | Screen shows "not available" without a retry button; features are refreshed from `/permission` at most once every 10 seconds |
| 401 from `/login` or `/change-password` | Wrong email or password | Message shown on the form; the session is untouched |

Other errors are mapped by `ErrorHandler`: the first Laravel validation message for 422, the backend `message` when there is one, otherwise a generic message per status code. The splash keeps the cached user when the network is down, so the app still opens offline.

## Rules

- Widgets render state and forward user actions to a Cubit. No business logic or API calls in widgets.
- Cubits call use cases only, `fold` or `switch` the `Either` into states, and check `isClosed` after every `await`.
- Repository impls wrap remote calls in `guardRemoteCall`, which checks `NetworkInfo` and converts every error with `ErrorHandler`.
- Use cases implement `excute` (spelling kept from the base project); pass `const NoParams()` when there is no input.
- Read states in the UI with a Dart `switch` over the sealed state. Freezed still generates `when`/`map`, but its docs mark them as legacy.
- Models are lenient: numbers may arrive as strings and blocks may be null or missing, so use the converters in `json_converters.dart` instead of plain casts.
- Every user-facing string lives in `AppStrings`.
- New preference keys go in `AppPreferences` and its `keys` allowlist.

## Add a new module

Example: an `invoices` list behind a tenant module `invoices`.

1. Add `invoices('invoices', AppSection.operations)` to `AppFeature`, and the permission to `AppPermissions` if the backend checks one.
2. Create `lib/features/invoices/` with the `data`, `domain` and `presentation` folders above.
3. Add the path to `ApiEndPoint` and the method to `ApiServices`, for example
   `@GET(ApiEndPoint.invoices) Future<InvoicesModelResponse> getInvoices(@Query('page') int page);`
   (`@Body()` for JSON bodies, `@MultiPart()` with a `FormData` body for uploads).
4. Model, data source, repository, use case, state, cubit, page and widgets, in the same shape as `wallet` (read-only) or `complaints` (with a form and a manager screen).
5. Add the route to `AppRoutes` and `AppRouter.onGenerateRoute`, and the module to `AppModules.all`.
6. Export the new files from `lib/exports.dart` and register the dependencies (next section).
7. Add the endpoint to `MockBackend` with the feature key, so the mock enforces the tenant check.
8. Run code generation, then `flutter analyze` and `flutter test`.

## DI registration checklist

In `injection_container.dart`, add one line per section and keep the section order:

- [ ] d) DataSource: `..registerLazySingleton<InvoicesRemoteDataSource>(() => InvoicesRemoteDataSourceImpl(sl()))`
- [ ] e) Repository: `..registerLazySingleton<InvoicesRepository>(() => InvoicesRepositoryImpl(sl(), sl()))`
- [ ] f) UseCase: `..registerLazySingleton(() => GetInvoicesUseCase(sl()))`
- [ ] g) Cubit: `..registerFactory(() => InvoicesCubit(sl()))`

Register data sources, repositories and services against their abstract type so tests can replace them. Sections a) to c) (preferences, services, network, Dio and ApiServices) are shared and rarely change. `SessionCubit` is the only lazy-singleton cubit, because the whole app shares one session.

## Code generation

Run after changing any Freezed class, JSON model or `ApiServices`:

```sh
dart run build_runner build
```

Use `dart run build_runner watch` while developing. The build_runner version used here (2.17) deletes conflicting outputs automatically, so the older `--delete-conflicting-outputs` flag is still accepted but ignored. Never edit `*.g.dart` or `*.freezed.dart` by hand.

## Backend

The base URL is `https://main-manager.test/api`. Requests carry `Authorization: Bearer <token>` and `Accept: application/json`; there is no tenant header, because the backend finds the tenant from the token. To use the real backend:

```sh
flutter run --dart-define=USE_MOCK_API=false --dart-define=API_BASE_URL=https://main-manager.test/api
```

Where the backend guide and the Postman collection disagree, the app follows the guide:

- Breaks and overtime send `type: in | out` (the collection shows `start`).
- `/attend-v2` sends `latitude` and `longitude` (the collection shows `lat` and `lng`).
- `/complaint-request` sends `type` and `user_note` (the collection shows `note`).

Open points with the backend are marked `TODO` in the code: the `/wallet` daily payload isn't documented (the model accepts the likely shapes), and `fcm_token` is a placeholder until Firebase is added.

## Mock API

`MockApiInterceptor` answers every endpoint above from `MockBackend`, an in-memory backend shaped after the guide and the Postman samples. It is on by default in debug and profile builds and off in release builds. State lasts for one app run.

Any password works except `wrong`. The email picks the persona:

| Email | Result |
| --- | --- |
| `ahmed@hr-co.test` | HR plan only (users, attendance, salaries, complaints), agent |
| `ahmed@pro.test` | Pro plan (everything except FitExpert), agent |
| `sara.manager@pro.test` | Pro plan, manager |
| `omar.admin@enterprise.test` | Every module including FitExpert, admin |
| `unknown@...` / password `wrong` | 401 "This email is incorrect" / "Wrong Password" |
| `deactivated@...` | 403 "Your account is deactivated" at sign in |
| `expired@...` / `suspended@...` | Signs in, then 401 / deactivated 403 on the next call |
| `downgraded@pro.test` | Signs in with Pro features while the server enforces HR |

Punches must be within 200 m of the company at 30.0444, 31.2357. On the iOS simulator:

```sh
xcrun simctl location <device-id> set 30.0444,31.2357
```

Clocking in after 09:15 asks for a delay reason, as the real backend does.

## Not built yet

These modules exist on the backend but are not in the app yet: programs, messages, errors, customer service, quality reviews and reports. The guide marks the related screens as not on mobile yet, and `transactions` has no mobile screen. Each one is added with the steps in "Add a new module".

## Tests

```sh
flutter test
```

- `test/app_flow_test.dart` runs the real app against the mock backend: sign-in per persona, module visibility, backend errors, session expiry, stale features, settings and sign out, and a full punch day.
- `test/app/network/mock_api_contract_test.dart` calls every `ApiServices` method through the generated client and the real models.
- Unit tests cover access rules, `SessionCubit`, `SessionInterceptor`, `ErrorHandler`, the documented sample payloads, home cards and leave request validation.
