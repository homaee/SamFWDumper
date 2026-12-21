# Research status and evidence ledger

Last reviewed: 2026-12-22

| Topic | Current finding | Caveat |
|---|---|---|
| LineageOS A55 support | Official A55 device page and install documentation exist | Re-check exact model and current maintainer instructions |
| Official unlock availability | LineageOS page previously stated no official unlock method, while unofficial methods may exist | Does not establish that an unofficial method is safe or applicable |
| One UI 8/9 toggle | Community reports describe OEM Unlocking being hidden on newer firmware | Not an official Samsung explanation for every SM-A556E build/region |
| KG LOCKED | Must be resolved through authorized managing party | Never patch, spoof, or bypass KG |
| EUB claims | Historical tool documentation advertises A55 EUB/bootloader functions | Not proof of Android 17 / revision I compatibility; no KG bypass |
| Temporary root | Kernel root does not inherently unlock bootloader | Different security boundary |
| Anti-rollback | Reported revision I is newer than Android 15 firmware previously specified by LineageOS | Never recommend downgrade without exact official evidence |

## Primary references
- LineageOS A55 device page: https://wiki.lineageos.org/devices/a55x/
- LineageOS A55 install guide: https://wiki.lineageos.org/devices/a55x/install/
- Samsung Knox Guard documentation: https://docs.samsungknox.com/admin/knox-guard/
- Android Platform Tools: https://developer.android.com/tools/releases/platform-tools

## Evidence standard
Record exact model/region, full build fingerprint and bootloader revision, publication/retrieval dates, source type (official, reproducible test, community report), limitations, and conflicts. Do not turn forum anecdotes into universal device rules.
