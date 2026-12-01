# First release gates — reduced scope

## Scope selected for this candidate

- Setvoryn (세트보린) brand.
- Adults aged 18 and older.
- No advertising SDK, ad requests, UMP, or usage analytics in the first release.
- Local workout records; no app account or workout upload.

This narrower scope is intended to remove the Families advertising workflow from this release candidate. It does not waive privacy, content-rating, trademark, local-law, or Google Play requirements.

## Evidence completed in the branch

- AdMob/UMP dependency, banner widget, privacy-options control, app IDs, and release workflow ad-ID inputs removed from the candidate.
- Android cloud backup and device-to-device transfer are disabled; workout records will not automatically migrate to a new Android device.
- Draft bilingual privacy policy and Data safety mapping added.
- A new candidate upload key is stored in GitHub Actions secrets; the public certificate fingerprint is recorded. It is not yet registered with Play App Signing.
- A bilingual static privacy page is included at `web/privacy-policy.html`; publish it through the existing GitHub Pages workflow after the release branch is merged.
- Preliminary Setvoryn brand-screening results and their limits recorded.

## Still required before production submission

1. Confirm the exact candidate is ad-free in its dependency graph and signed AAB; then reconcile the Play Ads declaration and Data safety form.
2. Publish the privacy policy at a stable public URL and verify it names the Play developer identity and working privacy contact.
3. Re-check the IARC rating against actual app content and save the target audience as 18+ only, if that remains the intended audience.
4. Choose a launch market only after a current market-specific trademark and local-law review. Current approved-market list is empty.
5. Complete store listing, signing-key verification, app-content forms, and final device QA on the exact candidate.
6. Verify Play Console's current production-access rules and any testing prerequisites for this developer account.

No Play submission, production availability, or rollout is authorized by this checklist itself. The owner's existing request to release still applies once these objective gates pass.
