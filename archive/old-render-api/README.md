# Old Render API (retired January 2027)

The Python API that ran on Render before everything moved to `api/index.py` on Vercel.
Kept for reference only: nothing uses it, and it isn't deployed (see `.vercelignore`).

- `handler.py`, `server.py`: the API as it last ran on Render
- `migrate.py`: the one-off move from Google Sheets to Supabase
- `12_fix_hgss_boss_names.sql`: a one-off data fix, already applied

These are the final versions from the `lotto-locke-api` repository (commit d8ce872).

## Commit history

```
d8ce872 2026-12-21 BDSP post-game: Elite Four rematch + Cynthia rematch boss strip
b34aa39 2026-12-21 Support Brilliant Diamond / Shining Pearl
5a1ec14 2026-12-21 Require a valid session token for every save
95eb174 2026-12-20 Close PIN bypass, hash PINs, cache reference data, one-shot bonus wheels, drop duplicate server pages
1bb423d 2026-12-20 Fix trades, journey-wheel repeats and journey-image punishments; share badge map; threaded server
a8a8803 2026-12-20 Move Lotto-Locke data into a lottolocke schema in the shared Supabase project
75b3d82 2026-11-09 Remove Supabase keepalive workflow
a364e36 2026-09-16 Add GitHub Actions workflow to keep Supabase project from auto-pausing
2daf14b 2026-07-31 Fix: friend view only shows currently-active punishments
837314d 2026-07-31 Merge pull request #5 from DavidGilani/claude/lotto-locke-handover-xumdmb
288a4e6 2026-07-10 Fix: bonus encounter pool draws from all earlier sections, not just this section's routes
b4b761d 2026-07-10 Merge pull request #4 from DavidGilani/claude/lotto-locke-handover-xumdmb
8dc2536 2026-07-10 Add SQL migration to fix HGSS boss names from city to trainer names
e7dd70c 2026-07-10 Fix: 2-player picks not loading for HGSS sections
524334a 2026-07-10 Merge pull request #3 from DavidGilani/claude/lotto-locke-handover-xumdmb
9d0d097 2026-07-10 Fix: version_filter infinite recursion for FireRed/LeafGreen
9845495 2026-07-10 Merge pull request #2 from DavidGilani/claude/lotto-locke-handover-xumdmb
8449674 2026-07-10 Fix: exclude globally-excluded Pokemon from all future wheel spins
0a0394c 2026-07-10 Merge pull request #1 from DavidGilani/claude/lotto-locke-handover-xumdmb
0d02860 2026-07-10 Fix: skip bonus wheel logic for sections with a normal wheel
76d8dc5 2026-07-10 Complete: version_filter, game prefix system, HGSS boss teams, all section scoping
80975f5 2026-07-10 Add game prefix system: namespace section/route names by game in all trainer tables
b028579 2026-07-09 Fix: boss teams HGSS, hasNormalWheel flag, FRLG load crash
42429ca 2026-07-09 Add version_filter: fix HGSS/FRLG section bleeding and complete all version scoping
77f97ac 2026-07-09 Add getBonusWheelData: catch-up pool + team cull for empty sections
1f7afd2 2026-07-09 Complete version_filter, boss team HGSS fix, dex type lowercase
233bb22 2026-07-09 Add version_filter: scope all DB queries by game version, fix HGSS sections bleeding into FRLG
681fdb6 2026-07-09 Fix HGSS version not saving: add HeartGold/SoulSilver to valid_versions
3b80cd5 2026-07-09 Normalise dex_map type1 to lowercase for consistent wheel colours
18a7aaf 2026-07-09 Add HGSS version support: version_filter, section/boss version-scoping, 4 versions
31417c1 2026-07-05 Add do_HEAD handler so UptimeRobot pings return 200 instead of 501
a317faa 2026-07-05 Fix punishment wheel to exclude only still-active punishments based on current section
171e994 2026-06-20 Use lotto-locke.com instead of vercel.app for journey-image back-link
06fddcb 2026-06-20 Use lotto-locke.com instead of vercel.app for journey-image back-link
cd6ba86 2026-06-20 Fix journey-image back-link to include trainer param
4862f3c 2026-06-20 Fix blank canvas capture by moving preview off-screen instead of using visibility:hidden
91fd4e5 2026-06-20 Fix 0x0 canvas by making preview container visible before html2canvas captures it, not after
8117d9d 2026-06-20 Set allowTaint false on html2canvas to surface tainted-image issues instead of silently breaking export
a77e40e 2026-06-20 Fix 0-byte journey image download by using Blob/createObjectURL instead of oversized data URI
a064d26 2026-06-20 Fix tainted canvas export by removing raw cross-origin sprite fallback, add export error reporting
428721a 2026-06-20 Escape trainer name before embedding in journey image page script
919722f 2026-06-20 Add evolution-aware mandate dedup, per-attempt boss battle log, fainted-section catch grouping fix
6a4bb6b 2026-06-20 Add general-purpose image proxy endpoint for boss and badge images
0815f88 2026-06-20 Order trainer_catches by id so My Team and friend view reflect catch order
10199f7 2026-06-10 Add punishments_by_section to journey image data
284d0e1 2026-06-10 Place fainted pokemon under their fainted section in journey image
1f32c97 2026-06-10 Add sprite proxy endpoint for journey image generation
fcb9cc7 2026-06-10 Add getJourneyImageData endpoint and fainted_in_section tracking
6ed6cf7 2026-06-10 Save fainted key in punishment results, fix picks fetch
bcd5111 2026-06-10 Add pick notification endpoints
3132e07 2026-06-10 Fix encounter data grouping to support out-of-order IDs
a9d5881 2026-06-07 fix display names lookup
8d89774 2026-06-07 fix display names, friend acceptance UI
d097f85 2026-06-07 fix notification logic, syntax warning
904ad39 2026-06-07 fix picks page buttons with data attributes
5cfbdef 2026-06-07 fix picks page button quoting
fe14a16 2026-06-07 fix picks page API URL
0154a55 2026-06-07 migrate to Supabase
edcaab9 2026-06-06 fix boss images, friend route, add caching
3a6ebbc 2026-06-06 fix do_GET indentation
6b71979 2026-06-06 fixes: boss images, friend/picks routes, acceptance badge
36af3a9 2026-06-06 add server.py
8152a8a 2026-06-06 Initial API setup
```
