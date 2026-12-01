# Android upload-key custody

This certificate is for the proposed Setvoryn Google Play upload key. It is **not yet registered with Google Play App Signing** and has not been used for a Play upload.

- Alias: `setvoryn-upload`
- SHA-256 certificate fingerprint: `39:32:D4:EA:34:C0:F6:F4:74:F6:2B:E5:28:F0:54:39:DE:10:8C:50:25:F4:E0:28:51:60:41:B9:92:A3:F3:71`
- Public certificate: [`android/setvoryn_upload_certificate.pem`](../../android/setvoryn_upload_certificate.pem)
- Private keystore and passwords: stored only in the repository's GitHub Actions secrets (`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEY_ALIAS`, `ANDROID_STORE_PASSWORD`, and `ANDROID_KEY_PASSWORD`). They are not committed to source control.

On first Play App Signing enrollment, verify the uploaded bundle is signed by this certificate and retain Google's separately generated app-signing key for device distribution. If the upload key is ever lost, request an upload-key reset through Play Console; do not create a replacement key silently for an existing app.
