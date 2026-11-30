# Google Play Data safety — first-release draft

**Candidate:** Setvoryn, adults 18+, no ads  
**Basis:** branch `release-evidence-draft` from Setvoryn PR #44, with AdMob/UMP dependencies removed locally.  
**Status:** draft only; confirm against the exact signed artifact before saving or submitting the Play form.

## Proposed answers

- The app itself collects or shares no user data: **No**, provided the final artifact contains no third-party SDK or service that transmits user data.
- Workout dates, movements, loads, repetitions, results, notes, and preferences are processed locally by the app. Google's Data safety guidance excludes on-device-only data that is not sent off-device from “collected.”
- No advertising, ad measurement, analytics, login, or workout upload is included in this candidate.
- Android Auto Backup and device-to-device transfer are disabled by the merged manifest and explicit Android backup/data-extraction exclusion rules. Confirm these rules in the final merged manifest and signed AAB before attesting.
- Support email is an external user-initiated email flow, not an in-app SDK data collection path; the privacy policy describes it.

## Required final check

Inspect the signed AAB's merged manifest, runtime dependency graph, and outbound traffic before entering “No data collected or shared.” Android backup is intentionally disabled, so Android workout history will not automatically migrate to a new device. This draft does not authorize a Play Console legal or policy attestation.

## Official sources

- [Google Play Data safety form guidance](https://support.google.com/googleplay/android-developer/answer/10787469)
- [Google Play SDK requirements and developer responsibility](https://support.google.com/googleplay/android-developer/answer/13323374)
- [Android Auto Backup](https://developer.android.com/identity/data/autobackup)
