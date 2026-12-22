# OneirAeon `vendor/gms` (Android 14 / arm64)

Prebuilt Google Mobile Services (BiTGApps **Omni** + **Google App / Velvet** for Circle to Search) for OneirAeon Android 14 QPR3 (`cr-a14`).

## Build Usage
- **Vanilla (default):** build as usual (without `WITH_GMS`).
- **GApps (Omni + CTS):** `WITH_GMS=true brunch <device>` (or pass `WITH_GMS := true` in device makefile).
- Override makefile via `GMS_MAKEFILE=gms_core.mk` if you ever want Core-only.

## Payload Sources
- Core & Omni packages, framework jars, fs-verity certs, overlay, and XML configs: `BiTGApps-arm64-14.0.0-20260822-112657-OMNI.zip`
- `Velvet` (`com.google.android.googlequicksearchbox`) + `VelvetOverlay`: NikGapps Android 14 `GoogleSearch` addon (`2026-02-04`)

## Notes
- `GmsCoreSetupPrebuilt` and `GoogleLoginService` are skipped (Android 7.1/8.x only).
- `GoogleExtServices` and `GoogleExtShared` are omitted so Android 14 keeps its AOSP Mainline APEX (`com.android.extservices`).
- Existing `vendor/addons` sysconfig XMLs (`google.xml`, `google_build.xml`, `google_exclusives_enable.xml`, `google-hiddenapi-package-whitelist.xml`) are not duplicated here; Circle to Search feature flags are placed in `google_contextual_search.xml`.
- `privapp-permissions-google-omni.xml` contains the verified A14 privileged permissions for `com.google.android.dialer` and `com.google.android.googlequicksearchbox`.
