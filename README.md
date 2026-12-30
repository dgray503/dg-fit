# DG Fit Family (version 1.5)

Installable, offline-capable family fitness PWA. DG Fit now focuses on workouts, activity, and wellbeing; adults can open MyFitnessPal separately. No diet tracking or AI meal analysis in this version.

## Adult training
- Beginner weeks 1–2: two strength days each week, two working sets per selected exercise, a comfortable starting load and 3–4 reps in reserve.
- Weeks 3–6: up to three full-body days, progress toward three sets on major lifts and two on accessories. Weeks 7 onward: up to four days (upper/lower split) for strength/muscle goals where availability permits. Easier weeks use two sets and lighter loads.
- Equipment-aware movement patterns: goblet/chair squat, bench/floor press or push-up, supported row or light band row, Romanian deadlift/hinge, reverse lunge, glute bridge, shoulder press, core work, calf raises and supporting exercises. Repeat fundamental exercises so progress can be measured. Never require a maximal lift. If using a barbell bench press use rated safety arms or a spotter.
- Session estimates include five minutes of initial warm-up; take additional warm-up sets and rest whenever necessary. Short sessions prioritize at least two working sets per selected exercise rather than one set of many exercises; longer 40–45 minute sessions allow more volume. Approximate volume depends on actual availability; ten weekly sets per muscle group is a useful adult hypertrophy target, not a minimum for results.
- Log weight and completed repetitions. If all sets reach the high end of the rep range with good technique and at least two reps remaining across two sessions, try the smallest available load increase; never increase volume and load simultaneously. No failure training required.
- Cardio starts gradually with comfortable treadmill walking, stationary bike or outdoor walking. Build toward 150 minutes of moderate activity per week including additional comfortable walks, not an imposed initial goal. Rest/avoid days remain protected.
- Evidence: ACSM 2026 resistance training guidelines https://acsm.org/resistance-training-guidelines-update-2026/ ; Currier et al. 2023 network meta-analysis https://pubmed.ncbi.nlm.nih.gov/37414459/ ; CDC adult activity guidance https://www.cdc.gov/physical-activity-basics/guidelines/adults.html . Evidence supports training approaches, not guaranteed individual outcomes or this app as a clinically validated program.

## Family and wellness
- Existing youth baseball program retained: equipment-aware strength and brief footwork, coordination or stamina blocks (10–15% of planned session), season and team workload controls, supervised age-appropriate progression. No youth weight or body-shape tracking.
- Track activity, steps, sleep, energy, mood, stress, soreness, mental clarity, optional adult measurements, and private progress photos. Direct video demonstration links. The app does not diagnose symptoms.
- Progress tab compares first and latest logged sets and previous activity/wellness records. Adult MyFitnessPal shortcut uses native app scheme where supported, with website fallback; no paid MFP integration or direct watch sync.

## Data migration
The existing local storage key and backup format are retained. The food interface, recipes, estimates, grocery tools, and diet questionnaire have been removed. Existing adult historical meal data is retained in legacy local records and JSON backups rather than deleted. Existing legacy caregiver logs remain local and are not exported. Old nutrition modules are disabled even if enabled in a previous profile. No profiles or workout history are reset; generated historical schedules may differ from older versions, but actual exercise logs stay on their dates.

## Hosting and verification
Serve the repository root with GitHub Pages. On iPhone, open in Safari, Share > Add to Home Screen. The service worker caches the core app for offline use. External videos and MyFitnessPal require connectivity. Export a private backup regularly; browser data can be cleared by the system or user. The optional Supabase cloud backup remains unprovisioned and is manual only, with adult ownership and explicit backup consent; use only a publishable key and review security/privacy before enabling. Child profiles are parent-managed, not independent sign-in accounts. Automated logic tests cover the adult plan, wellness, legacy migration, and youth safety. Real iPhone playback, native app launch and cloud sync are not verified.
