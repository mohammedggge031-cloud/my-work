# TEST-REPORT — اتجرّب إيه، وبأي دليل

كل نتيجة هنا جاية من أمر اتشغّل فعلًا يوم 2026-12-07. الملفات النصية الصغيرة اللي فيها الدليل محفوظة في [tests/evidence/2026-12-07/](tests/evidence/2026-12-07). أما الفيديوهات والـ logs الكاملة فبتتكتب في `tests/out/` على الجهاز، والفولدر ده متجاهَل في git.

## 1. الاختبارات الوظيفية — `bash tests/run-tests.sh` (11 من 11 نجحوا)

| # | الاختبار | النتيجة | الدليل |
|---|----------|---------|--------|
| 1 | Claude Code بيلاقي كل حاجة متثبّتة | PASS | 310 skill وأمر، و 25 agent، و 25 plugin. ولا عنصر مش اختياري ناقص. الـ MCP: claude-mem connected، و playwright connected، و 21st needs-auth |
| 2 | FFmpeg بـ libx264 | PASS | ملف h264 + aac مدته 2.0 ثانية |
| 3 | Whisper بيحوّل كلام لنص على الجهاز | PASS | الكلام اتعمل بـ `say` في macOS، والنص اللي طلع: "testing the toolkit speech recognition." |
| 4 | yt-dlp | PASS | قرا بيانات فيديو "Me at the zoo" من غير تحميل |
| 5 | `cartoon-episodes` ← `assemble.sh` | PASS | فيديو 1920×1080 مدته 4.1 ثانية |
| 6 | `3d-animation` ← `edit.py --print-vf` | PASS | filter من 488 حرف |
| 7 | `youtube-agent` ← `hookscore.py` | PASS | VERDICT 55 WORKABLE |
| 8 | `founder-skill`: اختباراته | PASS | Ran 29 tests، ونجحوا كلهم |
| 9 | `security-audit`: الـ validators | PASS | pass 65، fail 0 |
| 10 | `hallmark` ← sloplint على صفحة فيها مشاكل مقصودة | PASS | طلّع سطر ملاحظات |
| 11 | `anatomy`: بناء مثال | PASS | `dial-indicator.html` و `dial-indicator-light.html` |

## 2. أدوات الفيديو — `bash tests/video-frameworks.sh`

| الأداة | النتيجة | الدليل |
|--------|---------|--------|
| Remotion 4.0.548 | PASS | render لمشهد مدته ثانية: h264 بمقاس 320×180، 1.0 ثانية |
| HyperFrames 0.10.17 | PASS | `init` + render: h264 بمقاس 1920×1080، 10.0 ثواني |

## 3. الاسترجاع على جهاز جديد — `bash tests/restore-test.sh`

الاختبار بيعمل HOME فاضي مؤقت، وبيحط فيه skill اسمها `security-audit` وإعدادات (`theme` و plugin) كأنها بتاعة المستخدم. بعدها بيشغّل `bootstrap.sh` مرتين. فولدر `~/.claude` الحقيقي ما بيتلمسش.

| البند | أونلاين | أوفلاين (`--offline`، والـ git downloads مقفولة) |
|-------|---------|--------------------------------------------------|
| التثبيت | 72 اتثبّتوا، و 0 فشلوا | 71 اتثبّتوا، وواحد فشل، وده متوقع: `web-design-guidelines` مالهاش نسخة متأرشفة لأن الـ repo بتاعها من غير رخصة |
| skills الـ Drive | 14 اتثبّتوا | 14 اتثبّتوا، من النسخ المحفوظة على الجهاز |
| الـ skill اللي كانت موجودة | PASS، فضلت زي ما هي | PASS |
| الإعدادات اللي كانت موجودة | PASS، فضلت زي ما هي | PASS |
| Claude Code لاقى اللي اتثبّت | PASS: 69 من 69 skill، و 23 plugin | PASS: 68 من 68 skill، و 23 plugin |
| التشغيل التاني ما غيّرش حاجة | PASS | PASS |

**ملاحظات:**
- **رقم الـ plugins:** الـ 23 دول فيهم 5 من Claude نفسه (`cc-plugin-*`).
- **الأوفلاين:** plugins Anthropic الخمسة بتتثبّت من نسختها المتأرشفة باسم marketplace "toolkit-offline". السبب: Claude Code بيرفض أي marketplace اسمها شبه اسم marketplace بتاعة Anthropic.

## 4. اللي ما اتجرّبش بالكامل، وليه

| الأداة | الحالة | السبب |
|--------|--------|-------|
| سيرفر 21st (MCP) | Installed — Awaiting credentials — Not fully tested | محتاج تسجيل دخول منك: `/mcp` ← 21st |
| `hallmark`: توليد الصور | Installed — Awaiting credentials — Not fully tested | محتاج `TOGETHER_API_KEY` (مدفوع)، وممنوع في My Islam Academy |
| skills الـ Drive اللي بتولّد صور وفيديو | Installed — Subscription required for full functionality | محتاجة Seedance و Kling و Veo و ElevenLabs و Suno و Higgsfield، وكلها مدفوعة. الجزء المحلي منها اتجرّب (الاختبارين 5 و 6) |
| `3d-animation` ← `voice.py` | ما اتشغّلش | بيبعت النص لخدمة Microsoft (edge-tts). بيتشغّل بـ `uv run --with edge-tts python3 voice.py` لما تحتاجه |
| `marketing-skills` و `linkedin-agent` و `instagram-agent` و `unslop` و `floorplan` و `mattpocock-skills` و `hairline-*` و `rank` و `motion-design` وباقي skills الـ Drive | Installed — discovered | دي تعليمات لـ Claude من غير سكريبتات تتجرّب لوحدها. اللي اتأكد منه إن Claude Code بيلاقيها، وده اتعمل على الجهاز وفي الاسترجاع |
| الأدوات الاختيارية (`ponytail` و `impeccable` و `napkin` و `astryx` و `claude-seo` و `banana-claude`) | ما اتثبّتتش | مستنية قرارك |

## 5. إزاي تعيد الاختبارات

```bash
bash ~/claude-toolkit/tests/run-tests.sh            # الوظيفية (محتاجة إنترنت لـ yt-dlp)
bash ~/claude-toolkit/tests/run-tests.sh --offline  # من غير yt-dlp
bash ~/claude-toolkit/tests/video-frameworks.sh     # Remotion و HyperFrames (بتنزّل من npm)
bash ~/claude-toolkit/tests/restore-test.sh         # استرجاع كامل في HOME مؤقت
bash ~/claude-toolkit/tests/restore-test.sh --offline
```
