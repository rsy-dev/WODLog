# Adult-only ads in an all-ages app: engineering audit

2026-11-30. Base: `f9545d9aedd747eaddae0f47241a854001705e30`, PR #44 /
`rsy-dev/feat-admob-adaptive-home`. This implements the coordinator's approved
product decision; all ages remain the intended audience. It is not a legal
attestation and does not authorize any Play Console checkbox or release.

## Implemented boundary

An optional neutral age screen in Settings offers under 18, 18 or older, and
prefer not to say, with equal button styling and no default. It collects no DOB,
sends no age answer to a WODLog server, stores nothing on disk, and leaves all
workout features available. Unknown, under-18 and declined choices invoke neither
UMP nor explicit Mobile Ads initialization/loading. A non-adult cannot switch to
adult within that process. A fresh process requires a fresh decision.

An adult in a developer/test environment must complete a fresh UMP update, any
required form, known privacy-options status and `canRequestAds()` before request
configuration (G) and SDK initialization. Banner requests set non-personalized ads.
Failures and stale callbacks cannot activate ads. Required privacy options are
visible to adults in Settings. Revocation suspends/disposes the banner before
opening the form and rechecks permission. Backgrounding ends ad serving for that
process; privacy options remain usable. There is no SDK shutdown API in this
integration, so this does not certify zero background native SDK processing after
an earlier adult session. No child request is made; child flags are not misused to
label an adult as a child.

**No production geography is approved or inferred.** Normal release/profile ads
remain disabled, with sample IDs only. No locale, IP, SIM, or country picker is
used as invented legal clearance. `ADMOB_DEVICE_QA` is only for controlled adult
engineering QA and must be absent in distributed builds. This PR is a safe staging
change, not a live monetization release. UMP/sample IDs cannot test the owner's
actual account messages; absence of a form is not legal permission.

## Runtime SDK and data-flow inventory

| Component | Evidence and data flow | Remaining limit |
| --- | --- | --- |
| Flutter, localization/intl, icons, Riverpod, go_router, path, UUID | In-process rendering/navigation/formatting and local record IDs; no application-level outbound upload calls found | Not an independent license/terms or jurisdiction certification |
| Drift/SQLite, path_provider, JNI bridge | Native database in application-support `wodlog.sqlite`; records include dates, exercises, weights, results and free-text notes | OS backup is not disabled; local-only app code does not mean no cloud backup or sensitive child data |
| shared_preferences | Language, unit and weekly goal in device preferences; no age persistence introduced | OS backup/restore and shared-device access need disclosure |
| Google Mobile Ads Flutter 9.2.0 | Default Android resolved `com.google.android.gms:play-services-ads:25.5.0`; only banner format and sample IDs; Dart gate verified | Native initializer/provider exists before Dart; delay-measurement metadata is retained, but unit tests do not prove no native startup traffic |
| UMP 4.0.0 | Adult-only app calls; fresh information, form, permission, privacy options | Actual account message configuration and geography behavior require real-account/device QA |
| Google ad transitives | Resolved ads-api 25.5.0, ads-identifier 18.0.0, appset 16.0.1, measurement-sdk-api/base 20.1.2, base/basement/tasks, AndroidX | No separately configured Firebase Analytics, but measurement/identifiers remain inside the ad SDK; must not claim no analytics-related code |
| webview_flutter Android/WKWebView transitives | Included by ads plugin, no application WebView created | Ads/UMP may use native web content after adult activation |
| Platform/AndroidX startup and native Flutter plugins | Plugin registration and support infrastructure; UMP manager source lazily obtains consent information when called | Static inspection is not a complete network/identifier trace |

No account/login, developer backend, analytics calls, photo/camera/microphone
plugin, location plugin, or workout-upload call was found in the candidate's runtime
Dart code/dependencies. Workout source URLs are catalog text, not an embedded web
browser or automatic fetch. Web database assets are served by its hosting origin;
this audit's build target is Android. Email support is an external data flow when
users contact the listed address, including potential child correspondence.
Build/code-generation/test packages are not runtime data services.

The Android AD_ID permission is removed through manifest merging, including the
library-added declaration. Other native ad capabilities and app-set identifiers
are not claimed absent. Existing delay-app-measurement flags remain on both mobile
platforms. The source privacy policy has been corrected: it previously incorrectly
said there were no advertising SDKs. It now describes this test-only build and its
age/consent boundary; the public hosted version still requires reconciliation.

## Primary evidence

- [Families policy](https://support.google.com/googleplay/android-developer/answer/9893335?hl=en): mixed-audience data practices, SDK restrictions, age screening, content suitability and applicable laws cover the whole app. Suppressing child ads alone does not establish those obligations.
- [Families SDK list](https://support.google.com/googleplay/android-developer/answer/12955712?hl=en): AdMob `com.google.android.gms:play-services-ads` is listed for 19.0.0 or later. The resolved 25.5.0 falls within that published range; the [SDK Index](https://play.google.com/sdks/details/com-google-android-gms-play-services-ads) lists 25.5.0. Recheck the version-specific status at release. `USE_NEXT_GEN_SDK` is not enabled; the other Maven artifact is not covered by this evidence.
- [UMP setup](https://developers.google.com/admob/flutter/privacy) and [under-age guidance](https://developers.google.com/admob/flutter/privacy/gdpr): fresh updates, request permission, required privacy options; UMP age tags do not propagate to Mobile Ads. This implementation avoids invoking UMP for minors.
- [Targeting](https://developers.google.com/admob/flutter/targeting): configuration precedes initialization, including content ratings. The current child-treatment API exists but is unnecessary in a no-child-requests model.
- [Google SDK data disclosure](https://developers.google.com/admob/android/privacy/play-data-disclosure): IP, interactions, diagnostics and identifiers are processed by the ads SDK; non-personalized ads are not data-free. [Android setup](https://developers.google.com/admob/android/quick-start) requires consent/flags before explicit initialization.

## Exact outstanding release artifacts

The all-ages and adult-only-ad preferences are already answered. Do not ask the
owner to decide them again. The following evidence is still absent:

1. A named-country release matrix approved by the operator, with the relevant
   children's privacy/consent and content review for this app. No country can be
   added based solely on locale or on a successful UMP result. The approved set
   is currently empty; production ads remain disabled everywhere.
2. The operator's real AdMob app/banner IDs, published privacy messages and
   account settings, plus device QA evidence for each supported market's consent,
   denial, error, privacy-options and background paths. No mediation is enabled
   by this PR; any future mediation requires a new audit.
3. A reviewed and published privacy policy and matching Data safety declaration
   covering SDK/transitive data, local workout/free-text data, OS backup and
   support correspondence, with an operator contact/retention/deletion process.
4. Child-content assessment for the all-ages CrossFit/workout catalog (including
   strenuous weighted workouts, benchmark prescriptions and young-child use),
   and the applicable SDK/API terms review. The repo contains no evidence that
   this entire catalog is appropriate for every declared age bracket.
5. Native-device startup/background network and identifier evidence for the
   final artifact, including unknown/under-18 sessions, and an accepted handling
   policy for an initialized adult SDK on a shared device. Dart method-channel
   tests cannot prove an Android content provider or SDK performs no processing.

These are concrete release inputs, not a request to repeat product choices. No
engineering test here can truthfully assert that *every* API/SDK and app activity
complies with all applicable children's laws. The owner/operator remains the party
to evaluate the legal checkbox after the evidence exists. No checkbox, country
setting, signing configuration, production signing, submission or release changed.

## Verification of this change

- `flutter analyze`: passed without issues.
- `flutter test`: all 95 tests passed, including age/refusal/environment gates,
  stale consent and background callbacks, UMP failure at each stage, permission
  denial, unknown privacy status, initialization order, duplicate triggers,
  privacy options after stopping, banner disposal and non-personalized requests.
- Real plugin method-channel tests verify adult UMP parameters and the G cap
  before initialization; these are not live-account/network tests.
- Narrow 320px/large-text age-screen widget tests pass for English and Korean;
  existing workout UI tests pass across all 23 supported locales. New privacy
  strings in other locales use the existing English fallback and need language
  review before those markets are cleared.
- Android `:app:assembleDebug`: passed with process-local JDK 18. Flutter's local
  default selected Java 11, incompatible with this Gradle version; no machine-wide
  JDK setting or production signing was changed.
- `:app:dependencies --configuration debugRuntimeClasspath`: passed, confirming
  the SDK versions above. Final merged debug manifest was inspected: the
  `com.google.android.gms.permission.AD_ID` permission is absent, while
  AD_SERVICES permissions remain and are not claimed absent.
- `git diff --check`: passed. Local logs: `/tmp/wodlog-adult-analyze.log`,
  `/tmp/wodlog-adult-all-tests.log`, `/tmp/wodlog-adult-build.log`, and
  `/tmp/wodlog-adult-dependencies.log`.

No native device traffic capture, real AdMob account/form validation, iOS build,
or production artifact was performed. Those limits are intentional release gates,
not evidence that the app-wide attestation is satisfied.
