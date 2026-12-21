# Samsung A55 Bootloader Research

Read-only research and diagnostics for legitimate bootloader-unlock availability on Samsung Galaxy A55, initially SM-A556E.

**Safety boundary:** no Knox Guard, FRP, financing, enterprise-management, ownership-control, or secure-boot bypasses. No destructive flashing or downgrade instructions.

## Initial case
- Model: SM-A556E (a55x), Exynos 1480
- Reported firmware: `A556EXXUIEZJ1`
- Reported Android / One UI: Android 17 / One UI 9
- Reported bootloader revision: I (18)
- Reported KG state: LOCKED (latest report; earlier report said Completed)
- OEM Unlocking toggle: reportedly absent

These are user-reported, not independently verified. See [case study](docs/case-study-sm-a556e.md).

## Quick start (Windows)
Install Android Platform Tools, enable USB debugging, authorize this PC, then run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\collect-a55-diagnostics.ps1
```

This reads Android properties over ADB and writes a local report. It does not root, unlock, flash, reboot, wipe, or alter settings. Review and redact the report before sharing.

## Layout
- `docs/case-study-sm-a556e.md` — device-specific case and blockers.
- `docs/research-status.md` — evidence ledger.
- `docs/safety-and-scope.md` — boundaries.
- `scripts/collect-a55-diagnostics.ps1` — read-only collector.
- `tests/validate-report.ps1` — report structure check.

## Important distinctions
- Temporary kernel root is not bootloader unlock.
- CSC changes do not prove unlock authorization.
- EUB advertisements do not prove compatibility with this firmware or authorize KG changes.
- A device tree or recovery build does not prove flashing is safe.
- ROM availability does not establish that the bootloader can be unlocked.

Contributions should include exact model, build, bootloader revision, date, and source. Never publish IMEI, serial number, account identifiers, unlock tokens, or purchase documents.
