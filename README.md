# DG Fit Family (version 1.4.2)

A responsive, installable, offline-capable progressive web app. No build process or package installation required.

## Run locally
From this folder: `python -m http.server 8080`. Open http://localhost:8080. The sample profile is fictional and only created on request. Use your own profile to begin.

## GitHub Pages
1. Create a new repository in your GitHub account, e.g. `dg-fit`. Do not upload personal backups or records. 
2. Upload the contents of this directory (index.html at the root). GitHub Free requires a public repository for Pages. Only code, generic meal/exercise catalog and assets belong there.
3. Settings → Pages → Deploy from a branch → main → /(root) → Save.
4. Visit the HTTPS Pages URL shown by GitHub. On iPhone, open in Safari, Share → Add to Home Screen → Open as Web App. On Android use the browser install command. The service worker caches the app shell for offline use after initial load. External exercise links and cloud features need connectivity.
5. Use the app on your phone; the local database is browser storage, scoped to that device and URL. Export backups regularly; clearing browser data can erase it.

## Features
- Separate adult and parent-managed youth profiles; questionnaire for age, multiple goals, experience, equipment, optional adult height in feet/inches and measurements, target date and combined food preferences. The live roadmap recommends strength days based on goals, duration, experience and available time, with optional availability cap.
- Rule-based exercise plans: beginner ramp (one working set only for week 1; then two, and from week 9 three main/two accessory sets, with recovery weeks), equipment substitutions, date navigation, logs, easier weeks, rest timer and technique guides; external ACE photo/video library links.
- Meal suggestions and dropdown swaps, ingredient filters and adult-only approximate planned/eaten nutrition, custom meals; adult MyFitnessPal manual totals.
- Optional activity, steps, wellness, weight, water, and private local photos; weekly review/history. Youth profiles focus on enjoyable supervised movement and nourishing foods. No calorie, macro, weight or physique tracking for youth.
- Apple Watch/Health/Fitness totals entered manually. Web apps cannot access HealthKit directly.
- Local profile separation, export/import and optional adult cloud backup. Profiles on a shared unlocked device are not mutually private; use separate browser/OS accounts if that matters.

## Cloud setup (optional, not yet provisioned or live tested)
The app includes REST-based Supabase authentication and owner-only household backup, but you must create and configure a project. The UI supports adult sign-in/sign-up and manual push/pull with a revision check. It is not automatic real-time sync.
1. Create a project in your own Supabase account. In SQL editor run `schema.sql`.
2. Enable email authentication and email confirmation; configure the allowed redirect/site URL for your deployed Pages URL. Do not turn on public child registration. Confirm email in the provider flow, then return to the app and sign in.
3. Set the HTTPS project URL and public publishable key (or legacy anon key) in cloud-config.js before deploying so visitors can sign in directly. Alternatively, enter them in Settings → Cloud settings on each device. NEVER use a secret or service role key.
4. Sign in as adult. After consent, push a household backup. On another authorized device, configure same project and sign in, then pull. Independent adult accounts get independent RLS-protected backups. Child profiles are parent-managed within an adult household; independent child sign-in or restricted delegated access is not implemented. Do not share adult login with children.
5. When both devices have changes, export both, resolve the conflict manually and pull before pushing. No silent overwriting on revision mismatch. Photos stay local. Keep local exports private.
6. Before public launch, test row-level isolation with two actual accounts, email confirmation, cloud conflict behavior, recovery/deletion, privacy notice and child privacy requirements; implement delegated access, enforce adult signup on the server and perform privacy/security review. Do not collect children's data in a publicly launched service without appropriate privacy safeguards. Free tiers can change.

## Verification

Run `node tests/logic.cjs` for rule-engine and UI-output checks. A Playwright smoke test is included at tests/smoke.cjs (requires Playwright, an installed Chromium binary and a local server at port 8765). The executor did not have a working Chromium executable, so live-browser and real-device checks remain pending. The Supabase backend was not connected or tested live.

## Notes
Meal nutrients are illustrative estimates for adult portions (kcal computed from estimated P/C/F), not personalized calorie prescriptions. Allergy tags are not exhaustive; check products and cross-contact. Exercise demos link to real external libraries and include on-screen original step descriptions; they are not embedded videos. No medical advice, automatic Apple Watch integration, push notifications, multi-adult household collaboration, or AI-generated plans in this version.

### Version 1.2
- Oregon-inspired green and yellow palette, accessible day controls, improved mobile navigation and action buttons.
- 100 simple built-in recipes (25 breakfasts, 25 lunches, 30 dinners and 20 snacks), with ingredients, instructions, approximate adult nutrition, searchable browsing, and direct in-app recipe links. Recipes work offline.
- Choose preferred and unavailable workout days in the questionnaire. Availability is respected for planned strength/cardio; the recommendation favors recovery and preferred days, reducing frequency if fewer days are available. Existing profiles can edit their questionnaire.
- Copy ingredient names to a daily or weekly grocery list; selected meals populate lists automatically. Add any recipe's ingredients, check off purchases, or copy the list. Duplicate names are combined, not quantities.

### Version 1.3
- Adult Quick Log: enter everyday foods and portions in conversational text. A local catalog of common foods estimates energy and macros; review matches and edit amounts/units before saving. Unmatched foods require a selection or the existing manual custom-meal form. Estimates are generic and approximate, not a complete nutrient database.
- Saved meals mark the selected slot as eaten and update the daily planned and checked-as-eaten totals. Favorite meals remain available for reuse; one-off logs do not become future recommendations.
- MyFitnessPal: iPhone/iPad users can attempt a native app launch using the documented MFP URL scheme; an explicit website fallback stays available. This needs confirmation on a real iPhone and may vary by app/iOS version. No paid subscription or API integration.
- Parent-only optional historical nutrition records: an adult profile can enable a local PIN-protected caregiver view for youth. Youth-facing screens remain number-free and no child calorie targets, deficit, weight, or physique tracking are provided. Parent records are not included in exports or cloud backups; the local PIN is a convenience barrier, not real account isolation. Importing or clearing local storage can erase these records. Only use when helpful for care, not for restriction.

### Version 1.4
- Quick Log recognizes 42 common prepared dishes (including beef pho, ramen, burritos, tacos, pizza and restaurant-style meals), all 100 DG Fit recipe names, and individual foods and add-ons. The catalog is local and free, not an AI or live restaurant nutrition API.
- Standard dish portions have visible reference descriptions. Small and large portions scale standard estimates by 2/3 and 4/3; select exact weight/cups where supported. Examples: `beef pho`, `large bowl of beef pho with extra steak`, `2 slices of pepperoni pizza`. Unknown dishes must be matched or entered manually; the app does not silently invent values.
- Beef pho uses a 3-cup USDA survey estimate summarized at https://macroji.com/blog/pho-calories (566 kcal, 42.7 g protein, 41.2 g carbs, 24 g fat). Other prepared meals use illustrative recipe/portion estimates, not verified nutrition labels. Check labels and actual serving sizes, and use the linked free USDA FoodData Central search for unlisted items. Food allergy tags are not exhaustive; e.g., pho may contain fish sauce.
- Recent Quick Log meals and favorites can be re-logged. Existing saved records and optional adult nutrition settings remain unchanged. Child-facing nutrition counts remain disabled.


### Version 1.4.1 — Youth baseball and athletic skills
- Youth profiles can select **Baseball performance** plus **Build strength**. All home training days mix developmentally appropriate general strength and athletic/baseball skills, including coordination, balance, first steps, footwork, soft-ball fielding and supervised tee work.
- Choose team workload (in-season/year-round or off-season), recurring game/practice days, available gear, preferred days, time and target date. Team days are kept free of extra home workouts; in-season scheduling reserves recovery and limits home sessions to at most two nonconsecutive days per week, reducing frequency as team commitments increase. A temporary Skip home workout today control covers irregular commitments or fatigue without erasing logs.
- Equipment-aware exercises use light resistance bands, soft practice balls or baseballs at an appropriate field, glove, bat and tee, optional cones/markers and jump rope, with bodyweight alternatives. No maximal lifting, weighted bats, pitching workload, or high-effort throwing program.
- Youth skill practice starts with one round. From week 4, an optional second strength set is listed when time and recovery permit; easier weeks use one set. Original technique guides and links to MLB/USA Baseball demonstrations, AAP youth strength guidance and Pitch Smart are provided. Parent or qualified coach supervision and a safe practice space are required.
- Existing profiles, nutrition preferences, records, and adult programs are retained. The AI nutrition integration is not included in this release.


### Version 1.4.2 — Strength-first youth athletic training
- Youth baseball plans prioritize full-body strength: legs, back, chest, hips and core. Rotate one short athletic skill per session (footwork, soft-object hand-eye coordination, or comfortable stamina intervals). No tee hitting, glove fielding, or extra throwing in the scheduled home program.
- Allocate about 10–15% of planned session time to athletic skills (2–4 minutes for 15–30 minute sessions); the remainder includes general strength, warm-up and cool-down. Actual duration may vary; never rush warm-up or rest to meet a percentage. Team workload and nonconsecutive recovery scheduling are unchanged.
- From week 3, add a second controlled strength set where time and readiness allow; easier weeks reduce to one set. No maximal lifts or physique goals for youth.
- Exercise guides open individual demonstration videos (or a single-video page), not a multi-exercise library or search results. Use the written DG Fit movement instructions and age-appropriate intensity; demonstration videos may show different progressions. External video playback requires internet and can change over time.
