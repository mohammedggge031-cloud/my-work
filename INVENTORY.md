# INVENTORY — كل مصدر اتبعت، واتعمل فيه إيه

آخر تحديث: 2026-12-07. كل مصدر هنا اتفتح واتقرا قبل ما يتقرر فيه حاجة. الحالة مكتوبة بالظبط زي ما اتأكدت منها، والدليل في [TEST-REPORT.md](TEST-REPORT.md).

**معاني الحالة:**
- **Installed & tested:** متثبّت، وفيه اختبار حقيقي اتشغّل ونجح.
- **Installed — discovered:** متثبّت، و Claude Code لاقاه فعلًا (اختبار الاكتشاف)، بس مفيش اختبار وظيفي ليه لوحده.
- **Installed — Awaiting credentials — Not fully tested:** محتاج مفتاح أو تسجيل دخول انت اللي تعمله.
- **Installed — Subscription required for full functionality:** الأداة نفسها متثبّتة، بس شغلها الكامل محتاج اشتراك مدفوع في خدمة تانية.
- **Optional:** متأرشف ومتوصّف، ومش متثبّت لأنه بيشتغل لوحده (hooks أو ملفات في كل جلسة)، ومحتاج قرارك.
- **Not installed:** مع السبب.

## 1. أدوات GitHub من القايمة

| # | المصدر | النوع | الرخصة | التكلفة | الحالة | ملاحظات |
|---|--------|-------|--------|---------|--------|---------|
| 1 | [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) | plugin `marketing-skills` | MIT | مجاني | Installed — discovered | فيه `marketing-council` اللي في اللينك. بعض الـ skills بتتشابه مع `page-cro` و `form-cro` و `schema-markup` و `programmatic-seo` الموجودين؛ الـ namespace بيمنع التعارض |
| 2 | [nutlope/hallmark](https://github.com/nutlope/hallmark) | plugin `hallmark` | MIT | مجاني؛ توليد الصور محتاج `TOGETHER_API_KEY` | sloplint: Installed & tested · توليد الصور: Installed — Awaiting credentials — Not fully tested | **توليد الصور ممنوع في My Islam Academy** (القاعدة 7) |
| 3 | [lucasmarkes/hairline](https://github.com/lucasmarkes/hairline) ([الموقع](https://hairline.lucasmarkes.com/skills)) | skills `hairline-create` و `hairline-adopt` | MIT | مجاني | Installed — discovered | |
| 4 | [meta/astryx](https://github.com/meta/astryx) ([الدوكس](https://astryx.atmeta.com/docs/getting-started)) | skill `astryx` + `@astryxdesign/cli` | MIT | مجاني | Optional | design system لمشروع واحد: بيتثبّت جوه المشروع بس (`npx @astryxdesign/cli`) |
| 5 | [21st-dev/magic-mcp](https://github.com/21st-dev/magic-mcp) | MCP | — | مجاني بحدود | Installed — Awaiting credentials — Not fully tested | الـ repo ده قديم واتشال؛ بديله سيرفر 21st اللي جاي مع plugin `21st` (متثبّت). محتاج `/mcp` ← 21st ← تسجيل دخول |
| 6 | [heydamir/unslop](https://github.com/heydamir/unslop) | plugin `unslop` | CC-BY-4.0 | مجاني | Installed — discovered | |
| 7 | [Jakeschincariol/youtube-agent-skill](https://github.com/Jakeschincariol/youtube-agent-skill) | plugin `youtube-agent` | MIT | مجاني | Installed & tested | `hookscore.py` |
| 8 | [Jakeschincariol/linkedin-agent-skill](https://github.com/Jakeschincariol/linkedin-agent-skill) | plugin `linkedin-agent` | MIT | مجاني | Installed — discovered | |
| 9 | [Jakeschincariol/instagram-agent-skill](https://github.com/Jakeschincariol/instagram-agent-skill) | plugin `instagram-agent` | MIT | مجاني | Installed — discovered | اتلاقى من ملف Drive (ig-profile و ig-viral و ig-reel نسخ أقدم منه) |
| 10 | [Jakeschincariol/founder-skill](https://github.com/Jakeschincariol/founder-skill) | plugin `founder-skill` | MIT | مجاني | Installed & tested | 29 unit test |
| 11 | [haydenschmitty/floorplan](https://github.com/haydenschmitty/floorplan) | plugin `floorplan` | MIT | مجاني | Installed — discovered | |
| 12 | [pixel-agents-hq/pixel-agents](https://github.com/pixel-agents-hq/pixel-agents) | إضافة VS Code + hooks لـ Claude | — | مجاني | Not installed | محتاج VS Code (مش موجود على الجهاز) وبيضيف hooks لـ Claude: قرارك |
| 13 | [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | skill `security-audit` | MIT | مجاني | Installed & tested | 65 validator نجحوا |
| 14 | [mattpocock/skills](https://github.com/mattpocock/skills) | plugin `mattpocock-skills` | MIT | مجاني | Installed — discovered | `prototype` و `code-review` و `tdd` بيتشابهوا مع موجودين؛ الـ namespace بيفصلهم |
| 15 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | plugin `ponytail` | MIT | مجاني | Optional | بيشغّل hooks |
| 16 | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | plugin `impeccable` | Apache-2.0 | مجاني | Optional | بيشغّل hooks |
| 17 | [affaan-m/ECC](https://github.com/affaan-m/ECC) | 16 skill و 9 agent (متثبّتين من قبل) | MIT | مجاني | Installed — discovered | الـ plugin الكامل ما اتثبّتش: تكرار كبير و hooks كتير. الجزء اللي بنستخدمه مثبّت على commit |
| 18 | [wheresryan22/anatomy](https://github.com/wheresryan22/anatomy) | skill `anatomy` | MIT | مجاني | Installed & tested | اتبنى منه مثال dial-indicator |
| 19 | [remotion-dev/remotion](https://github.com/remotion-dev/remotion) | مكتبة npm لكل مشروع (4.0.548) | Remotion License | مجاني للأفراد والشركات لحد 3 أشخاص؛ غير كده رخصة شركة | Installed & tested (جوه مشروع تجربة) | مش متأرشف: رخصته مش مفتوحة المصدر |
| 20 | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | plugin `hyperframes` + CLI 0.10.17 | Apache-2.0 | مجاني | Installed & tested | render فيديو 1920×1080 |
| 21 | [FFmpeg/FFmpeg](https://github.com/FFmpeg/FFmpeg) | برنامج n8.1.4 + libx264 | GPL (بسبب libx264) | مجاني | Installed & tested | اتبنى من المصدر في `~/.local/opt` |
| 22 | [openai/whisper](https://github.com/openai/whisper) | uv tool 20250625 | MIT | مجاني، شغال على الجهاز | Installed & tested | |
| 23 | [yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) | uv tool 2026.12.6 | Unlicense | مجاني | Installed & tested | |
| 24 | [ethanplusai/sellbird](https://github.com/ethanplusai/sellbird) | برنامج تسويق بالإيميل | AGPL | مجاني + حسابات إيميل | Not installed | بيبعت إيميلات وبيشغّل برنامج في الخلفية: قرارك |
| 25 | [blader/napkin](https://github.com/blader/napkin) | skill `napkin` | MIT | مجاني | Optional | بيكتب `.claude/napkin.md` في كل جلسة |
| 26 | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) | plugin `claude-mem` (17.2.4، متثبّت من قبل) | Apache-2.0 | مجاني | Installed & tested (الـ MCP connected) | مش متأرشف: الـ repo حوالي 1 GB؛ بيتثبّت من الـ marketplace |
| 27 | [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) | مجموعة ملفات DESIGN.md | MIT | مجاني | متأرشف كمرجع | مش أداة بتتثبّت؛ في [documents/](documents/README.md) |
| 28 | [wespreadjam/aeo-resources](https://github.com/wespreadjam/aeo-resources) | قايمة مصادر AEO | بدون رخصة | مجاني | مرجع (لينك بس) | من غير رخصة ما ينفعش ننسخه في repo عام |
| 29 | [webild.io](https://www.webild.io/) | خدمة مدفوعة لبناء مواقع بالـ AI | تجارية | مدفوعة | Not installed — Subscription required for full functionality | مفيش حاجة تتثبّت؛ وبتتعارض مع قاعدة "ولا حاجة AI" في My Islam Academy |
| 30 | [mohammedggge031-cloud/my-work](https://github.com/mohammedggge031-cloud/my-work) | الـ repo ده | — | — | — | |
| 31 | [remotion-dev/skills](https://github.com/remotion-dev/skills) | skills لـ Remotion | — | مجاني | مرجع | لقيته من البحث، ما اتثبّتش: Remotion نفسها بتتثبّت لكل مشروع |

## 2. ملفات Google Drive (10 من القايمة + 3 لقيتهم جواهم)

الملفات دي **من غير رخصة**، فالـ repo العام فيه اللينك والـ sha256 بس. الملفات نفسها متخزّنة على الجهاز في `archives/local/` (متجاهَلة في git)، و [installers/drive-skills.sh](installers/drive-skills.sh) بينزّلها من Drive ويتأكد من الـ sha256 قبل التثبيت.

| # | Drive ID | الملف | اتعمل فيه إيه | الحالة |
|---|----------|-------|---------------|--------|
| D1 | `1t7WKRqkngcowmqN6-3pUYFvV_aLW95KD` | skill `rank` | اتثبّت | Installed — discovered |
| D2 | `1reOurTnXJJWrqBkoVlC0Hb2wOtHOYa1q` | PDF من 3 صفحات: برومبت إعلان تجريبي لـ Amazon معمول بالكود، فيه لينك affiliate لـ Higgsfield | مستند، مش أداة | متأرشف محليًا |
| D3 | `1DqX2yWsO54SUdky0Yy1O7pLtpsQKuzO_` | skill `3d-animation` (استوديو كامل) | اتثبّت | Installed & tested (`edit.py`) — التوليد نفسه: Subscription required for full functionality |
| D4 | `1r6pYeHjQAIaF3qX7Dh_imPyMTGizY3p-` | skill `cartoon-episodes` | اتثبّت | Installed & tested (`assemble.sh`) — التوليد: Subscription required for full functionality |
| D5 | `1ui_ooGVXscGFQ_6hllbEN7kIB9b9ENiY` | skill `documentary` | اتثبّت | Installed — Subscription required for full functionality |
| D6 | `1b0vKiPaI-gKGc9Jqaj8NO4BhEBNUBNxW` | 5 skills: `claymation` و `paper-animation` و `skeleton-ads` و `song-style-ad` و `talking-object` | اتثبّتوا | Installed — Subscription required for full functionality |
| D7 | `1-iPcczzGRrGcd780qzMM_boUNpZgCgJX` | skill `motion-design` | اتثبّت | Installed — Subscription required for full functionality |
| D8 | `1l19w3fFL5hbJca6CZWEQ07P6uVHo9eXT` | skill `commercial-pipeline` | اتثبّت | Installed — Subscription required for full functionality |
| D9 | `13i_Pt9CTK8dvMvivCz3isaKrdsXmVUw2` | نص عربي: تعريف بالـ Claude Creative Skills | مستند | متأرشف محليًا |
| D10 | `1v7jPeKOdOvD-D37I3PZb635tdIamfago` | PDF من 25 صفحة: Viral Motion Reel Playbook (عربي) | مستند، واتتبعت اللينكات اللي فيه | متأرشف محليًا |
| L1 | `14RYXzew4aKOgY_WCzcO_ifnRjaExmvBm` | فيديو MP4 مثال، 1920×1080، 8 ثواني | مستند | متأرشف محليًا |
| L2 | `1WFbZuVH6FH-vvzgCgmrjsgzf-9IP12Xe` | نص: كل برومبتات الـ Playbook | مستند | متأرشف محليًا |
| L3 | `1sfAzWbYYfz7DqM5Wf2oxT7s6bGpNfm0-` | zip فيه 6 skills و Prompts.txt | اتثبّت منه `arabian-motion-video-director` و `animation-director` و `character-visual-director`؛ و ig-* اتستبدلوا بالـ plugin رقم 9 | Installed — discovered |

**"Subscription required" ليه:** الـ skills دي بتكتب برومبتات وخطط لمولّدات صور وفيديو وصوت مدفوعة (Seedance و Nano Banana و Kling و Veo و ElevenLabs و Suno و Higgsfield). الجزء المحلي منها (القص والتجميع بـ FFmpeg، والتعليق الصوتي المحلي) اتختبر.

**ممنوع في My Islam Academy:** كل الـ skills اللي بتولّد صور أو فيديو بالـ AI (القاعدة 7 في المشروع).

## 3. الأدوات اللي كانت في الجايد من قبل (اتأرشفت المرة دي)

| المصدر | اللي بنستخدمه منه | الرخصة | متأرشف؟ |
|--------|-------------------|--------|---------|
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 12 skill | MIT | أيوه |
| [affaan-m/ECC](https://github.com/affaan-m/ECC) | 16 skill و 9 agent | MIT | أيوه (الجزء ده بس) |
| [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills) | 11 skill | MIT + المحتوى CC-BY-4.0 | أيوه (الجزء ده بس) |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `web-design-guidelines` | مفيش LICENSE في الـ repo | لأ: لينك بس |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | plugin | MIT (الصور جواه بالـ credits بتاعتها) | أيوه |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | plugin | MIT | أيوه |
| [21st-dev/claude-code-plugin](https://github.com/21st-dev/claude-code-plugin) | plugin | Apache-2.0 | أيوه |
| [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) | 5 plugins | Apache-2.0 | أيوه (الـ 5 دول بس) |
| [AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo) | plugin اختياري | MIT | أيوه |
| [AgriciDaniel/banana-claude](https://github.com/AgriciDaniel/banana-claude) | plugin اختياري (صور AI) | MIT | لأ: توليد صور بالـ AI ومحتاج مفتاح Gemini مدفوع |
| skills ووكلاء المشروع | 20 في [own/](own) | بتاعتك | جوه الـ repo |
