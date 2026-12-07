# INSTALLATION-REPORT — اتثبّت إيه، فين، وبأنهي نسخة

تاريخ التثبيت: 2026-12-07، على macOS (Apple Silicon) بـ node 26.13 و python 3.13 و uv 0.13.6 و git 2.50.1.

## 1. قبل أي تغيير

- اتفحص `~/.claude` الأول: فيه 52 skill موجودين كـ links لفولدر `.claude` بتاع My Islam Academy (D-126)، و plugins متفعّلة من قبل. **ولا واحد فيهم اتلمس:** السكريبت بيكتب "kept, not installed by this toolkit" وبيعدّي.
- نسخة احتياطية من الإعدادات قبل التثبيت: `~/.claude/backups/toolkit-20261207-025826/` (فيها `settings.json` وقوايم الـ plugins والـ marketplaces وأسماء الـ skills والـ agents).
- كل حاجة الجايد ثبّتها متسجّلة في `~/.claude/toolkit-installed.txt` (النوع، الاسم، المصدر والـ commit). ده اللي بيخلّي التشغيل التاني ما يغيّرش حاجة، وما يمسحش حاجة مش بتاعته.

## 2. على مستوى الجهاز كله (user scope)

### skills جديدة في `~/.claude/skills` (18)

| الـ skill | المصدر | النسخة |
|-----------|--------|--------|
| `security-audit` | cloudflare/security-audit-skill | `c1c8a8c1471069fb0e188eeaff69b8e8db6564a8` |
| `anatomy` | wheresryan22/anatomy | `1482e8469b0a9e0d8cc18ea2740a01423d29ae80` |
| `hairline-create` و `hairline-adopt` | lucasmarkes/hairline | `034f4bf9902c6adcf3cf39d82f85e6010cb4e094` |
| `rank` و `motion-design` و `3d-animation` و `cartoon-episodes` و `documentary` و `commercial-pipeline` و `claymation` و `paper-animation` و `skeleton-ads` و `song-style-ad` و `talking-object` و `arabian-motion-video-director` و `animation-director` و `character-visual-director` (14) | ملفات Google Drive | كل ملف بالـ sha256 بتاعه في [installers/drive-skills.txt](installers/drive-skills.txt) |

### plugins جديدة (متفعّلة في `~/.claude/settings.json`)

| الـ plugin | الـ marketplace | النسخة | الـ commit |
|------------|-----------------|--------|------------|
| `marketing-skills` | marketingskills | 2.14.47 | `b985a4d730746020a35e0cc5b40b41ce09b296d4` |
| `founder-skill` | founder-skill | 1.0.0 | `fd9385b0cfe1b96bebce3898fbd506d73eff5a9d` |
| `youtube-agent` | youtube-agent-skill | 1.0.0 | `a2feb2104981a375ffd4f87ee04f4f5344ac43c6` |
| `linkedin-agent` | linkedin-agent-skill | 1.0.0 | `add2c23882fe79180737d242ff80a5da205eda6a` |
| `instagram-agent` | instagram-agent-skill | 1.0.0 | `d03c56bb598be770c60b201f94237e5d1a4268a6` |
| `unslop` | heydamir | 8091f22aaf30 | `8091f22aaf303843caf45528541f746b4767e3de` |
| `hallmark` | hallmark | 2.0.0 | `04977e15f3dfd6ee4b74c887dac3eb52665d6c92` |
| `floorplan` | floorplan | 0.11.0 | `94f81b463b7617e06d873ac71323ce71644c8399` |
| `mattpocock-skills` | mattpocock | 1.3.2 | `3e16bfae7f8810fc16e49adce5e7fe0773c79762` |
| `hyperframes` | hyperframes | 0.10.17 | `1f22886db23f919e695eb2f0f01088db507491b0` |

اللي كانوا متثبّتين من قبل وفضلوا زي ما هم: `claude-mem` (17.2.4)، و `frontend-design` و `code-review` و `code-simplifier` و `playwright` و `mcp-server-dev` من marketplace Anthropic.

### برامج سطر الأوامر (في `~/.local`، من غير brew ومن غير sudo)

| البرنامج | النسخة | اتثبّت إزاي | الرخصة |
|----------|--------|-------------|--------|
| FFmpeg + ffprobe | n8.1.4 (commit `c76d21d928d5f6e10e3c7c896ce0c29681baacff`) | اتبنى من المصدر بـ `--enable-gpl --enable-libx264` في `~/.local/opt/ffmpeg-8.1.4` | GPL |
| x264 | `b35605ace3ddf7c1a5d67a2eb553f034aef41d55` | اتبنى من المصدر في `~/.local/opt/x264` | GPL |
| openai-whisper | 20250625 | `uv tool` على Python 3.12 | MIT |
| yt-dlp | 2026.12.6 | `uv tool` | Unlicense |
| pkgconf | 3.0.7.post0 | `uv tool` (عشان بناء FFmpeg بس) | ISC |

كلهم في [tools/cli-tools.txt](tools/cli-tools.txt)، و [installers/cli-tools.sh](installers/cli-tools.sh) بيثبّتهم. لو فيه ffmpeg فيه libx264 على الجهاز من قبل، بيسيبه ومايبنيش.

**libx264 ليه:** سكريبتات `cartoon-episodes` و `3d-animation` بتطلّع H.264، والنسخة الأولى من غيره (LGPL) فشلت معاهم.

## 3. لكل مشروع لوحده (مش على الجهاز كله)

| الأداة | ليه لكل مشروع | إزاي |
|--------|---------------|------|
| Remotion 4.0.548 | مكتبة npm جوه مشروع الفيديو، ورخصتها بتتحدد حسب حجم الشركة | `npx create-video@4.0.548` أو `npm i remotion@4.0.548` جوه المشروع |
| HyperFrames CLI 0.10.17 | بيعمل مشروع فيديو جوه الفولدر | `npx hyperframes@0.10.17 init <اسم>` |
| Astryx (`@astryxdesign/cli`) + skill `astryx` | design system خاص بمشروع واحد | `bash install.sh --project /path --with astryx`، وبعدها `npx @astryxdesign/cli` جوه المشروع |

**My Islam Academy:** فيه من قبل `taste-skill` و `ui-ux-pro-max` و `21st` على مستوى المشروع، وفضلوا زي ما هم. **ما اتضافلوش أي حاجة جديدة**، لأن:
- قاعدة المشروع 7 بتمنع أي صورة أو فيديو أو أيقونة معمولة بالـ AI. فالـ skills دي ممنوعة فيه: كل الـ skills اللي من Drive، وتوليد الصور في `hallmark`، و `banana-claude`.
- الـ skills الجديدة اللي ليها علاقة بيه (`security-audit`، `unslop`، `marketing-skills`) متاحة أصلًا من مستوى الجهاز، وهي استشارية: قواعد المشروع هي اللي تمشي.

**Alhamd Academy:** ما اتلمسش.

## 4. اختياري: متأرشف ومش متثبّت

**قرارك (2026-12-07):** `ponytail` و `impeccable` و `napkin` يفضلوا مقفولين. الباقي بيتثبّت بس لما تطلبه.

| الأداة | بتعمل إيه لوحدها | للتثبيت |
|--------|------------------|---------|
| `claude-mem` | ذاكرة بين الجلسات: worker في الخلفية و hooks. **متثبّت على الماك ده** | `bash bootstrap.sh --with claude-mem` |
| `ponytail` | hooks بتشتغل مع أدوات Claude | `--with ponytail` |
| `impeccable` | hooks بتشتغل مع أدوات Claude | `--with impeccable` |
| `napkin` | بيكتب `.claude/napkin.md` في كل جلسة | `--with napkin` |
| `astryx` | design system لمشروع واحد | `bash install.sh --project /path --with astryx` |
| `claude-seo` | hooks حماية وفحص schema مع كل قراءة وتعديل ملف | `--with claude-seo` |
| `banana-claude` | صور AI بمفتاح Gemini مدفوع | `--with banana-claude` (ممنوع في My Islam Academy) |

`--with` بياخد اسم أداة اختيارية أو أكتر (`--with claude-mem,napkin`)، ويثبّت دول بس. و `--with-optional` بيثبّتهم كلهم. واسم غلط بيوقف التثبيت ويعرض الأسماء الصح.

## 5. ما اتثبّتش، وليه

| الأداة | السبب |
|--------|-------|
| sellbird | بيبعت إيميلات باسمك وبيشغّل برنامج في الخلفية، ورخصته AGPL: قرارك |
| pixel-agents | محتاج VS Code (مش موجود)، وبيضيف hooks لـ Claude |
| magic-mcp | قديم واتشال؛ بديله سيرفر 21st المتثبّت |
| ECC كامل | أغلبه تكرار، وفيه hooks كتير؛ الـ 25 حاجة اللي بنستخدمها متثبّتين على commit |
| webild.io | خدمة مدفوعة لبناء مواقع بالـ AI: مفيش حاجة تتثبّت |
| aeo-resources | قايمة لينكات من غير رخصة: مرجع بس |
| awesome-design-md | ملفات مرجعية مش أداة: متأرشفة في `archives/vendor` |

## 6. التكرار والتعارض

- **أسماء skills متشابهة:**
  - `page-cro` و `form-cro` و `schema-markup` و `programmatic-seo` موجودين في sickn33 وفي `marketing-skills`.
  - `prototype` و `code-review` و `tdd` موجودين في emil و ECC وفي `mattpocock-skills`.
  - **ليه مفيش تعارض:** كل plugin بيظهر باسمه قبل الـ skill (`marketing-skills:page-cro`)، والـ skill العادية بتفضل باسمها، فالاتنين بيشتغلوا.
- **ig-profile و ig-viral و ig-reel:**
  - اللي في Drive نسخ أقدم من الـ plugin `instagram-agent` (MIT).
  - فاتثبّت الـ plugin بس.
- **الـ skills اللي اسمها زي skill عندك:**
  - السكريبت بيلاقيها، وبيسيبها زي ما هي.
  - اتجرّب ده في اختبار الاسترجاع بـ skill اسمها `security-audit`.
