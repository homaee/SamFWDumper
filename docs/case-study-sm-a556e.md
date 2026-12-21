# Case study: Galaxy A55 5G SM-A556E

## Reported configuration

| Field | Reported value |
|---|---|
| Model | SM-A556E |
| Codename | a55x |
| SoC | Exynos 1480 |
| Firmware | A556EXXUIEZJ1 |
| Android / One UI | Android 17 / One UI 9 |
| Bootloader revision | I (18) |
| Kernel | 6.1.162-android14-11 |
| OEM Unlocking toggle | Missing |
| Download Mode KG | LOCKED (latest report) |
| Bootloader | Locked |

These are user-reported and need reconfirmation. An earlier report said KG Completed; this conflicts with the latest LOCKED report. Verify the current Download Mode display.

## Two separate questions

1. **Authorization:** KG, FRP, organization management, financing status, and device policy can affect whether an unlock is authorized.
2. **Firmware policy:** a missing OEM Unlocking toggle may reflect firmware policy or device state. A single Android property cannot conclusively identify the cause.

KG LOCKED alone does not prove theft or a particular financing arrangement. Resolve the record with the original seller, finance provider, organization administrator, or Samsung support using proof of purchase. This project will not alter or evade KG.

## Firmware and ROM compatibility

The LineageOS installation documentation previously reviewed for SM-A556E specified an older Android 15 firmware build. The reported device is on a much newer bootloader revision. Do not attempt a downgrade: rollback protection may reject older bootloaders, and forced downgrade attempts can brick the phone.

Even if an authorized unlock path becomes available, ROM compatibility must be checked against the installed vendor firmware, bootloader revision, and current maintainer instructions.

## Evidence still needed

- Download Mode: PRODUCT NAME, OEM LOCK, KG STATE, FRP LOCK, WARRANTY VOID, RP SWREV.
- Output from the included read-only ADB collector.
- Exact build number from Settings > About phone > Software information.
- Purchase channel category (outright / installments / second-hand / organization). Do not upload receipts or personal identifiers.

## Stop conditions

Do not modify the device while KG is LOCKED, FRP is active, ownership/management is unresolved, OEM unlock authorization is absent, or exact firmware compatibility is unknown.
