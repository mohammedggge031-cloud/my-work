# Claude Toolkit — الجايد بتاعي

كل الأدوات اللي بستخدمها مع Claude Code في مكان واحد: الـ plugins والـ skills والـ agents، وكل أداة **بتتنزل من مصدرها الأصلي** بالنسخة المثبّتة هنا. أمر واحد بيثبّتهم على أي جهاز، وأي أداة جديدة بلاقيها بتتضاف بسطر واحد.

- **[tools.txt](tools.txt)** — قايمة الأدوات: كل أداة في سطر، بمصدرها والنسخة.
- **[install.sh](install.sh)** — بيثبّت كل اللي في القايمة.
- **[new-project.sh](new-project.sh)** — بيجهّز أي مشروع جديد بأمر واحد.
- **[connectors.md](connectors.md)** — الموصّلات والـ MCP والبرامج اللي بتتظبط مرة واحدة.
- **[sources.md](sources.md)** — كل المصادر الأصلية بنسخها، ولينك "إيه الجديد" لكل مصدر — للتحديث.
- **[own/](own)** — الـ skills والـ agents اللي كتبتها: طريقة شغل وكالة كاملة (فريق مراجعين، مجلس مديرين، فحوص قبل التسليم).
- **[templates/](templates)** — ملفات تبدأ بيها أي مشروع جديد.
- **[playbook.md](playbook.md)** — الخطوات اللي بنمشي بيها في أي مشروع موقع بالترتيب، والدروس اللي اتعلمناها.
- **[bootstrap.sh](bootstrap.sh)** — أمر واحد لجهاز جديد: الأدوات كلها، وskills الـ Drive، وبرامج سطر الأوامر (FFmpeg و Whisper و yt-dlp)، مع نسخة احتياطية من إعداداتك قبلها.
- **[installers/](installers)** — مثبّت skills الـ Drive (باللينك والـ sha256) ومثبّت برامج سطر الأوامر.
- **[archives/](archives/README.md)** — نسخة من كل مصدر رخصته بتسمح، للتثبيت من غير إنترنت.
- **[tests/](tests)** — اختبارات حقيقية لكل أداة فيها سكريبت، واختبار استرجاع كامل في HOME مؤقت.

**التقارير:** [INVENTORY.md](INVENTORY.md) (كل مصدر وحالته) · [INSTALLATION-REPORT.md](INSTALLATION-REPORT.md) · [TEST-REPORT.md](TEST-REPORT.md) · [LICENSES.md](LICENSES.md) · [SECURITY.md](SECURITY.md) · [documents/](documents/README.md)

**الأدلة:** [الاسترجاع](guides/RESTORE.md) · [الإعدادات والمفاتيح](guides/CONFIGURATION.md) · [التوافق](guides/COMPATIBILITY.md) · [الاعتماديات](guides/DEPENDENCIES.md) · [الصيانة](guides/MAINTENANCE.md) · [أنهي أداة لأنهي مشروع](guides/PROJECT-INTEGRATION.md)

## الخلاصة — أمرين بس

| عايز إيه | الأمر |
|----------|-------|
| **جهاز جديد** | `git clone https://github.com/mohammedggge031-cloud/my-work.git ~/claude-toolkit && bash ~/claude-toolkit/install.sh` |
| **جهاز جديد بكل حاجة** (skills الـ Drive وبرامج الفيديو) | `git clone https://github.com/mohammedggge031-cloud/my-work.git ~/claude-toolkit && bash ~/claude-toolkit/bootstrap.sh` |
| **من غير إنترنت** | `bash ~/claude-toolkit/bootstrap.sh --offline` |
| **مشروع جديد** (من جوه فولدر المشروع) | `bash ~/claude-toolkit/new-project.sh` |

بعد أي واحد منهم: **اقفل Claude وافتحه تاني**.

## التثبيت على أي جهاز

**المطلوب:** Claude Code (تطبيق Claude على الكمبيوتر أو الـ CLI) و git. على الماك، لو أول مرة يطلب "Command Line Tools": وافق، واستنى التثبيت يخلص.

**أسهل طريقة** — الصق ده لـ Claude Code على الجهاز:

```text
نزّل الجايد بتاعي وثبّته لكل المشاريع:
git clone https://github.com/mohammedggge031-cloud/my-work.git ~/claude-toolkit
bash ~/claude-toolkit/install.sh
وقولّي النتيجة بالظبط.
```

**أو من Terminal:**

```bash
git clone https://github.com/mohammedggge031-cloud/my-work.git ~/claude-toolkit && bash ~/claude-toolkit/install.sh
```

بعدها **اقفل Claude وافتحه تاني** عشان يحمّل كل حاجة.

### اختيارات التثبيت

| الأمر | بيعمل إيه |
|-------|-----------|
| `bash install.sh` | لكل المشاريع على الجهاز (`~/.claude`) |
| `bash install.sh --project /path/to/project` | لمشروع واحد بس (`/path/to/project/.claude`) |
| `bash install.sh --with claude-mem` | ومعاها أداة اختيارية واحدة أو أكتر بالاسم (`--with claude-mem,napkin`)، والباقي يفضل مقفول |
| `bash install.sh --with-optional` | ومعاها كل الأدوات المتعلّمة "اختياري" (بتشتغل لوحدها — اقرا وصفها الأول) |
| `bash install.sh --no-plugins` | الـ skills والـ agents بس |
| `bash install.sh --offline` | من النسخ اللي في `archives/vendor` من غير تنزيل (كل نسخة بتتطابق بالـ sha256 الأول) |

السكريبت آمن يتشغّل كذا مرة: بيثبّت الجديد، ويحدّث اللي نسخته اتغيّرت في القايمة، و**ما بيلمسش أي skill أو agent ما ثبّتهوش هو** (بيقول عليها "kept"). اللي ثبّته متسجّل في `~/.claude/toolkit-installed.txt`.

## إضافة أداة جديدة

**أسهل طريقة:** قول لـ Claude في أي جلسة:

> ضيف دي على الجايد بتاعي: [رابط الأداة على GitHub]

الـ skill اللي اسمها `my-toolkit` (متثبتة مع الجايد) بتعمل الباقي: تفحص الأداة ورخصتها، وتثبّت النسخة، وتضيف السطر، وتحدّث الجدول تحت، وتثبّتها، وترفع التعديل.

**باليد:**
1. ضيف سطر في `tools.txt` في قسمه (الشرح في أول الملف).
2. `bash guide.sh` — يكتب الجداول تحت من القايمة.
3. `bash install.sh` — يثبّت الجديد.
4. `git add -A && git commit -m "Add <name>" && git push`

## تحديث أو حذف أداة
- **تحديث:** قول لـ Claude "شوف التحديثات في الجايد بتاعي"، أو افتح [sources.md](sources.md) وشوف كل مصدر اتغيّر فيه إيه. باليد: غيّر النسخة (الـ commit) في سطورها، وشغّل `bash guide.sh` و `bash install.sh` — بيحدّثها لوحده.
- **حذف:** شيل سطرها و `bash guide.sh`. السكريبت ما بيمسحش حاجة من الجهاز لوحده: امسح فولدرها من `~/.claude/skills` أو ملفها من `~/.claude/agents`، والـ plugin من `/plugin` جوه Claude.

## القواعد
- **الـ repo ده عام:** ولا مفتاح ولا كلمة سر ولا token ولا بيانات عميل أو مشروع خاص تتحط فيه — أبدًا.
- **الأدوات الخارجية بتتنزل من مصدرها وقت التثبيت**، فرخصتها وأصلها محفوظين. ونسخة احتياطية من اللي رخصته بتسمح بس بتتحفظ في `archives/vendor` (بملف رخصتها) للتثبيت من غير إنترنت. واللي من غير رخصة (زي ملفات Drive) بيتحفظ لينكه والـ sha256 بتاعه بس.
- **كل أداة مثبّتة على commit محدد**، فمفيش حاجة بتتغيّر من غير ما تعرف.
- **قبل إضافة أي أداة:** الرخصة، النشاط، وقراءة ملفاتها كلها.
- **الأدوات اللي بتشتغل لوحدها** (hooks، برامج في الخلفية) بتتعلّم "اختياري" وما بتتثبتش إلا بـ `--with <اسمها>` أو `--with-optional`.

## مشروع جديد
من جوه فولدر المشروع:

```bash
bash ~/claude-toolkit/new-project.sh
```

بيحدّث الجايد من GitHub، ويثبّت أو يحدّث كل الأدوات، وينسخ ملفات [templates/](templates) للمشروع (أي ملف موجود في المشروع ما بيتكتبش فوقه). بعدها املا اللي بين [ ] في الملفات دي:
- `CLAUDE.md` — قواعد الشغل وبروتوكول الوكالة (بيتحمّل في كل جلسة).
- `PROJECT_BRIEF.md` — كل الحقائق والقرارات والأسئلة (بيتحدّث بـ `brief-intake`).
- `ROADMAP.md` — المراحل وإحنا فين.
- `WRITING_STYLE.md` — نمط كتابتك، من نصوص كتبتها بإيدك.

الـ skills اللي في `own/` بتعتمد على الملفات دي. ولو مشروع عنده نسخة خاصة من skill بنفس الاسم: Claude بيقدّم النسخة العامة اللي في `~/.claude/skills` — فغيّر اسم النسخة الخاصة، أو ثبّت الجايد للمشروع ده بـ `--project`.

## حاجات بتتظبط باليد
كلها في [connectors.md](connectors.md): تسجيل دخول 21st، موصّلات حساب Claude (Figma، Vercel، Supabase، Semrush)، إضافة Claude في Chrome، وصلاحيات الماك، والبرامج — كل واحدة مرة واحدة على الجهاز.

## مراجع للقراية
- [wespreadjam/aeo-resources](https://github.com/wespreadjam/aeo-resources) — مقالات وأبحاث وأدوات عن الظهور في إجابات الذكاء الاصطناعي (AEO و GEO). مش skill ومن غير رخصة، فبيتقري من مصدره بس.

## الأدوات

<!-- tools:start -->
### Plugins (23)

| الـ Plugin | بتعمل إيه | المصدر |
|---|---|---|
| `frontend-design` | تصميم واجهات مميزة مش شبه القوالب | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| `code-review` | مراجعة الكود والبحث عن الأخطاء | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| `code-simplifier` | تبسيط الكود من غير ما شغله يتغيّر | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| `playwright` | تجربة المواقع في متصفح حقيقي | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| `mcp-server-dev` | بناء أدوات ربط (MCP) | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| `taste-skill` | ذوق واتجاه فني ضد شكل مواقع الـ AI | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) |
| `ui-ux-pro-max` | أنماط وألوان وخطوط وقواعد UX جاهزة للبحث | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |
| `21st` | مكتبة مكوّنات 21st.dev (محتاجة مفتاحك) | [21st-dev/claude-code-plugin](https://github.com/21st-dev/claude-code-plugin) |
| `claude-seo` (اختياري) | SEO كامل: 29 skill و 20 agent — بيشغّل hooks حماية وفحص schema مع كل قراءة وتعديل ملف | [AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo) |
| `claude-mem` (اختياري) | ذاكرة بين الجلسات — بيشغّل hooks وبرنامج في الخلفية | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) |
| `banana-claude` (اختياري) | صور بالـ AI من Gemini (توليد وتعديل) — بيشغّل سيرفر MCP بـ Python ومحتاج مفتاح Gemini مدفوع؛ ما يتستخدمش في مشروع قاعدته "ولا صورة AI" | [AgriciDaniel/banana-claude](https://github.com/AgriciDaniel/banana-claude) |
| `marketing-skills` | 53 skill تسويق: CRO وكوبي و SEO وتحليلات وتسعير، ومنها marketing-council (مجلس خبراء تسويق) | [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) |
| `founder-skill` | 11 skill بتختبر فكرة بيزنس قبل الإطلاق: تسعير، منافسين، مجلس مستشارين | [Jakeschincariol/founder-skill](https://github.com/Jakeschincariol/founder-skill) |
| `youtube-agent` | 11 skill لقناة يوتيوب: السكريبت والهوك، العنوان والصورة، الفصول، الاحتفاظ بالمشاهد | [Jakeschincariol/youtube-agent-skill](https://github.com/Jakeschincariol/youtube-agent-skill) |
| `linkedin-agent` | 11 skill لحساب لينكدإن: البوستات والتعليقات والردود وتقييم البروفايل | [Jakeschincariol/linkedin-agent-skill](https://github.com/Jakeschincariol/linkedin-agent-skill) |
| `instagram-agent` | 13 skill لحساب إنستجرام: الريلز والكاروسيل والكابشن والبروفايل والريلز الناجحة في النيش | [Jakeschincariol/instagram-agent-skill](https://github.com/Jakeschincariol/instagram-agent-skill) |
| `unslop` | بيشيل شكل الـ AI من واجهة موجودة (gradients و glow و emoji) | [heydamir/unslop](https://github.com/heydamir/unslop) |
| `hallmark` | بيبني صفحات ضد شكل الـ AI من 50 ثيم؛ توليد الصور فيه بمفتاح Together وممنوع في مشروع قاعدته "ولا صورة AI" | [nutlope/hallmark](https://github.com/nutlope/hallmark) |
| `floorplan` | خريطة تفاعلية لكود أي مشروع: الأجزاء والملفات والطلبات وإزاي بيتوصلوا | [haydenschmitty/floorplan](https://github.com/haydenschmitty/floorplan) |
| `mattpocock-skills` | 27 skill هندسة: TDD، تشخيص الـ bugs، specs وتذاكر، مراجعة كود | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `hyperframes` | فيديو من HTML بالكود (محتاج ffmpeg و Chrome)؛ النشر على HeyGen بحساب بس | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) |
| `ponytail` (اختياري) | بيخلّي الكود أقصر — hooks بتشتغل مع بداية كل جلسة وكل رسالة وكل subagent | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) |
| `impeccable` (اختياري) | تدقيق ونقد الواجهات — hooks بتشتغل مع بداية الجلسة وبعد كل Edit/Write وفي آخرها | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |

### Skills (58)

| الـ Skill | بتعمل إيه | المصدر |
|---|---|---|
| `emil-design-eng` | تلميع الواجهات والتفاصيل اللي بتفرق في الإحساس | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/emil-design-eng) |
| `animate` | بناء حركة صح من الأول | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/animate) |
| `animation-performance` | حركة ناعمة من غير تقطيع | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/animation-performance) |
| `choreograph` | كذا عنصر بيتحركوا مع بعض كحركة واحدة | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/choreograph) |
| `review-animations` | مراجعة الحركة الموجودة | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/review-animations) |
| `find-animation-opportunities` | فين الحركة بتفيد وفين ما ينفعش | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/find-animation-opportunities) |
| `gestures` | سحب وسوايب و sheets ماشية مع الصباع | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/gestures) |
| `break-ui` | اختبار الواجهة بأسوأ بيانات ممكنة | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/break-ui) |
| `mobile-native` | الموقع يتحس كأنه تطبيق على الموبايل | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/mobile-native) |
| `learn-taste` | يتعلّم ذوقك من أمثلة بتحبها | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/learn-taste) |
| `prototype` | نماذج سريعة لتجربة فكرة | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/prototype) |
| `pick-ui-library` | اختيار مكتبة المكوّنات المناسبة | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/0f2e23b32bb1265e84cff8d3e75785fec953fb1b/skills/pick-ui-library) |
| `seo` | مراجعة SEO عامة | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/seo) |
| `i18n-sync` | مزامنة ملفات الترجمة | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/i18n-sync) |
| `e2e-testing` | اختبارات من أول لآخر بـ Playwright | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/e2e-testing) |
| `tdd-workflow` | الاختبار قبل الكود | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/tdd-workflow) |
| `verification-loop` | حلقة تحقق قبل تسليم الشغل | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/verification-loop) |
| `browser-qa` | فحص الموقع بعد النشر في متصفح | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/browser-qa) |
| `accessibility` | سهولة الوصول (WCAG 2.2) | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/accessibility) |
| `react-performance` | أداء React و Next.js | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/react-performance) |
| `security-review` | مراجعة أمان | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/security-review) |
| `postgres-patterns` | أنماط PostgreSQL | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/postgres-patterns) |
| `database-migrations` | تعديل قاعدة البيانات بأمان (migrations) | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/database-migrations) |
| `click-path-audit` | تتبّع كل زرار لحد النتيجة النهائية | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/click-path-audit) |
| `production-audit` | فحص قبل الإطلاق | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/production-audit) |
| `market-research` | بحث سوق ومنافسين بمصادر | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/market-research) |
| `brand-discovery` | مقابلة لاكتشاف هوية البراند | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/brand-discovery) |
| `brand-voice` | صوت الكتابة من نصوص حقيقية | [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/skills/brand-voice) |
| `seo-hreflang` | فحص hreflang | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/seo-hreflang) |
| `nextjs-seo-indexing` | مشاكل الفهرسة في Next.js | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/nextjs-seo-indexing) |
| `programmatic-seo` | صفحات بالجملة من غير محتوى ضعيف | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/programmatic-seo) |
| `seo-cannibalization-detector` | صفحتين بيتنافسوا على نفس الكلمة | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/seo-cannibalization-detector) |
| `schema-markup` | البيانات المنظمة (schema) | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/schema-markup) |
| `seo-drift` | رصد التغيير اللي بيضر الـ SEO | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/seo-drift) |
| `seo-geo` | الظهور في إجابات الذكاء الاصطناعي | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/seo-geo) |
| `i18n-localization` | تعدد اللغات والـ RTL | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/i18n-localization) |
| `page-cro` | تحويل الصفحة لعملاء | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/page-cro) |
| `form-cro` | تحسين الفورمات | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/form-cro) |
| `nextjs-app-router-patterns` | أنماط Next.js App Router | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills/tree/560b762c309d6b96315855d7968727d3bca7df20/skills/nextjs-app-router-patterns) |
| `web-design-guidelines` | قواعد واجهات Vercel، بتتجاب من مصدرها وقت المراجعة | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/1a2c79d4e6c4a2283dc2c614b6538cbe1ed5ca62/skills/web-design-guidelines) |
| `security-audit` | تدقيق أمني لكود بفريق agents معزولين (الـ skill اللي بدأ بيها نظام Cloudflare) | [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill/tree/c1c8a8c1471069fb0e188eeaff69b8e8db6564a8/skills/security-audit) |
| `anatomy` | يشرح فكرة تقنية كجسم isometric تفاعلي بأجزاء دقيقة (محتاج Node و Chrome) | [wheresryan22/anatomy](https://github.com/wheresryan22/anatomy/tree/1482e8469b0a9e0d8cc18ea2740a01423d29ae80/.) |
| `hairline-create` | رسم توضيحي تفاعلي من فكرة، في ملف HTML واحد | [lucasmarkes/hairline](https://github.com/lucasmarkes/hairline/tree/034f4bf9902c6adcf3cf39d82f85e6010cb4e094/skills/hairline-create) |
| `hairline-adopt` | يحوّل SVG عندك لرسم تفاعلي بنفس قواعد hairline | [lucasmarkes/hairline](https://github.com/lucasmarkes/hairline/tree/034f4bf9902c6adcf3cf39d82f85e6010cb4e094/skills/hairline-adopt) |
| `napkin` (اختياري) | بيشتغل في كل جلسة لوحده وبيكتب .claude/napkin.md جوه كل مشروع | [blader/napkin](https://github.com/blader/napkin/tree/27fa60a895de4383b26a539136bc983155cb979c/.) |
| `astryx` (اختياري) | design system من Meta: لمشروع بيستخدمه بس (bash install.sh --project)، عشان ما يدخلش على هوية مشروع تاني | [meta/astryx](https://github.com/meta/astryx/tree/08c80908b90bec71353fd87a674721680fe4682a/plugins/astryx/skills/astryx) |
| `brief-intake` | تسجيل كل معلومة من صاحب الشغل في ملف المشروع | [الجايد ده](own/skills/brief-intake) |
| `review-board` | مجلس 4 مديرين: يتعمل ولا لأ، يتسلّم ولا لأ | [الجايد ده](own/skills/review-board) |
| `agency-review` | الوكالة كلها تنتقد الشغل بعد التنفيذ وتحسّنه | [الجايد ده](own/skills/agency-review) |
| `page-research` | دراسة المتصدّرين في جوجل قبل أي صفحة | [الجايد ده](own/skills/page-research) |
| `site-seo-audit` | تدقيق SEO شامل لموقع قائم: تقني، منافسين، كلمات، فهرسة، بالأولوية | [الجايد ده](own/skills/site-seo-audit) |
| `brand-copywriter` | كتابة بصوت صاحب الشغل من غير أثر AI | [الجايد ده](own/skills/brand-copywriter) |
| `expert-translation` | ترجمة خبير بالكلمة اللي أهل كل لغة بيدوّروا بيها | [الجايد ده](own/skills/expert-translation) |
| `seo-i18n-check` | فحص SEO متعدد اللغات وبوتات الذكاء الاصطناعي | [الجايد ده](own/skills/seo-i18n-check) |
| `done-check` | تعريف "خلصت" بالدليل | [الجايد ده](own/skills/done-check) |
| `design-standard` | معيار ضد شكل تصميم الـ AI | [الجايد ده](own/skills/design-standard) |
| `editorial-standard` | دقة ومصادر وكتابة بشرية قبل أي نشر | [الجايد ده](own/skills/editorial-standard) |
| `my-toolkit` | إضافة وتحديث وحذف أدوات الجايد ده | [الجايد ده](own/skills/my-toolkit) |

### Agents — مراجعين مستقلين (17)

| الـ Agent | بتعمل إيه | المصدر |
|---|---|---|
| `seo-specialist` | مراجع SEO تقني | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/seo-specialist.md) |
| `e2e-runner` | بيكتب ويشغّل اختبارات من أول لآخر | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/e2e-runner.md) |
| `a11y-architect` | مراجع سهولة الوصول | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/a11y-architect.md) |
| `performance-optimizer` | بيلاقي البطء ويصلّحه | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/performance-optimizer.md) |
| `security-reviewer` | مراجع أمان | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/security-reviewer.md) |
| `database-reviewer` | مراجع قواعد بيانات (Postgres و Supabase) | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/database-reviewer.md) |
| `react-reviewer` | مراجع كود React | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/react-reviewer.md) |
| `typescript-reviewer` | مراجع كود TypeScript | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/typescript-reviewer.md) |
| `silent-failure-hunter` | الأخطاء اللي بتعدّي في صمت | [affaan-m/ECC](https://github.com/affaan-m/ECC/blob/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b/agents/silent-failure-hunter.md) |
| `brief-compliance-reviewer` | بيطابق الشغل على كل اللي صاحب الشغل طلبه | [الجايد ده](own/agents/brief-compliance-reviewer.md) |
| `ux-reviewer` | بيجرّب الصفحة بإيده كزائر حقيقي | [الجايد ده](own/agents/ux-reviewer.md) |
| `brand-design-reviewer` | الهوية والحرفة وأي شكل AI | [الجايد ده](own/agents/brand-design-reviewer.md) |
| `ui-system-reviewer` | الـ design system وكل المقاسات والـ RTL | [الجايد ده](own/agents/ui-system-reviewer.md) |
| `seo-geo-reviewer` | استراتيجية الـ SEO والتقني وإجابات الذكاء الاصطناعي | [الجايد ده](own/agents/seo-geo-reviewer.md) |
| `content-reviewer` | الصوت وأثر الـ AI والتفرّد والحقائق المؤكدة | [الجايد ده](own/agents/content-reviewer.md) |
| `translation-reviewer` | بيراجع كل ترجمة على أصلها | [الجايد ده](own/agents/translation-reviewer.md) |
| `qa-cro-reviewer` | بيثبت إن الشغل شغال من أوله لآخره ومعاه مسار التحويل | [الجايد ده](own/agents/qa-cro-reviewer.md) |
<!-- tools:end -->
