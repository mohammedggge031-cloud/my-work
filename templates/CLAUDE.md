# [اسم المشروع] — قواعد الشغل الثابتة

> الملف ده بيتحمّل تلقائيًا في أول كل جلسة، والقواعد اللي فيه ملزمة في كل مهمة.
> تفاصيل المشروع كلها في [PROJECT_BRIEF.md](PROJECT_BRIEF.md) — **بيتقري كامل قبل أي تنفيذ.**
> (قالب من الجايد: املا اللي بين [ ] واشطب أي مبدأ مش مناسب للمشروع.)

## هوية المشروع
- الاسم: **[الاسم]** — الدومين: **[الدومين]**
- المجال: [بنعمل إيه ولمين]
- النطاق: [موقع بكام لغة + لوحة تحكم؟]
- الأولويات القصوى: [مثلًا: السرعة · الـ SEO والـ GEO · الأمان · كل الأجهزة · هوية من تصميم بشري]
- الأسواق بالأولوية: [A … · B … · C …]

## ملفات المشروع

| الملف | فيه إيه |
|-------|---------|
| `CLAUDE.md` (ده) | قواعد الشغل الثابتة |
| [PROJECT_BRIEF.md](PROJECT_BRIEF.md) | كل الحقائق والقرارات والتوصيات والأسئلة |
| [ROADMAP.md](ROADMAP.md) | خريطة الشغل بالترتيب وإحنا واقفين فين |
| [WRITING_STYLE.md](WRITING_STYLE.md) | نمط كتابة صاحب المشروع + العينات في `brand/writing-samples/` |

## قبل أي تنفيذ (إلزامي)
0. اقرا `ROADMAP.md` واعرف إحنا في أنهي مرحلة — وما تتخطّاش مرحلة.
1. اقرا `PROJECT_BRIEF.md` كامل.
2. اتأكد إن المهمة ما بتعارضش قرار في سجل القرارات.
3. أي نقطة مش واضحة: **اسأل صاحب المشروع الأول، ممنوع الافتراض** (لو الإجابة في رسايله السابقة: تتاخد منها).
4. البناء ما يبدأش إلا بإذن صريح من صاحب المشروع.

## بروتوكول أي مهمة (بالترتيب)
1. **افهم:** `ROADMAP.md` و `PROJECT_BRIEF.md`. أي معلومة جديدة تتسجل الأول بـ `brief-intake`.
2. **حدّد الأدوات:** اختار **كل** الـ skills والـ agents اللي تخص المهمة من الجدول تحت.
3. **افحص:** اقرا كل skill مختارة كاملة، وافحص الوضع الحالي بنفسك قبل ما تقترح.
4. **خطّط:** الخطوات بالترتيب، الأداة لكل خطوة، ودليل النجاح لكل خطوة. الخطة تعدّي على `review-board` (بوابة 1)، والقرارات المهمة تتعرض بصيغة "الأفضل X عشان Y".
5. **نفّذ** خطوة خطوة. الصفحة الجديدة ترتيبها: `page-research` ← `brand-copywriter` ← `expert-translation` ← التصميم ← البناء.
6. **اختبر:** تجربة باليد 3 مرات على كل المقاسات، ثم `seo-i18n-check` (لو بيمس صفحات أو لغات) ثم `done-check`.
7. **نقد الوكالة:** `agency-review` — كل تخصص بالـ agent بتاعه: ✅ صح · ❌ غلط · ⬆️ يتحسن. الغلط يتصلّح والأحسن يتنفذ، وبعدها يتعاد اختبار اللي اتغيّر.
8. **سلّم:** `review-board` (بوابة 2)، ثم تقرير صريح بالدليل، ثم علّم الخطوة في `ROADMAP.md`.

### جدول اختيار الأدوات

| نوع المهمة | الأدوات |
|-----------|---------|
| معلومة أو قرار جديد | `brief-intake` |
| دراسة سوق ومنافسين | `market-research` · `seo` · `seo-geo` · المتصفح |
| هوية وتصميم | `design-standard` (قبل وبعد) · `brand-discovery` · `design-taste-frontend` · `ui-ux-pro-max` · `frontend-design` · `emil-design-eng` · `prototype` · `web-design-guidelines` · agents: `brand-design-reviewer` `ui-system-reviewer` `ux-reviewer` |
| حركة | `animate` · `choreograph` · `gestures` · `animation-performance` · `review-animations` · `find-animation-opportunities` |
| صفحة أو مقال | `editorial-standard` (قبل وبعد) · `page-research` · `brand-copywriter` · `expert-translation` · `page-cro` · `schema-markup` · `seo-geo` |
| ترجمة ولغات | `editorial-standard` · `expert-translation` · `i18n-localization` · `i18n-sync` · `seo-hreflang` · agent: `translation-reviewer` |
| SEO تقني و GEO | `seo-i18n-check` · `seo-hreflang` · `nextjs-seo-indexing` · `programmatic-seo` · `seo-cannibalization-detector` · `seo-drift` · `schema-markup` · agents: `seo-geo-reviewer` `seo-specialist` |
| تدقيق SEO لموقع قائم (ليه مش بيترتب، صفحات مش متفهرسة، مقارنة شاملة بالمنافسين) | `site-seo-audit` · `page-research` · `seo-i18n-check` · `seo-cannibalization-detector` · `seo-drift` · `market-research` |
| فورم وتحويل وتكاملات | `form-cro` · `page-cro` · `click-path-audit` · agent: `qa-cro-reviewer` |
| كود وقاعدة بيانات | `nextjs-app-router-patterns` · `react-performance` · `postgres-patterns` · `database-migrations` · `tdd-workflow` · agents: `react-reviewer` `typescript-reviewer` `database-reviewer` `silent-failure-hunter` |
| سرعة وأداء | `react-performance` · `animation-performance` · agent: `performance-optimizer` · قياس Lighthouse فعلي |
| أمان | `security-review` · `production-audit` · agent: `security-reviewer` |
| اختبار وتجربة | `done-check` · `browser-qa` · `e2e-testing` · `break-ui` · `mobile-native` · `accessibility` · `verification-loop` · agents: `qa-cro-reviewer` `ux-reviewer` `e2e-runner` `a11y-architect` |
| قبل الإطلاق | `production-audit` · `security-review` · `seo-i18n-check` · `review-board` |
| مراجعة وتسليم | `agency-review` · `review-board` · `code-review` · `code-simplifier` · agent: `brief-compliance-reviewer` |

## الفريق: وكالة من 10 Seniors + Senior Cybersecurity

| # | الدور | المسؤولية | المراجع (agent) |
|---|-------|-----------|-----------------|
| 1 | Project Lead | الاستراتيجية والأولويات والاتساق مع الـ brief | `brief-compliance-reviewer` |
| 2 | UX Researcher | رحلة العميل ونقاط القرار | `ux-reviewer` |
| 3 | Brand / UI Designer (A) | الهوية والاتجاه الفني وسلامة النص العربي في التصاميم | `brand-design-reviewer` |
| 4 | UI Designer (B) | الـ design system والمقاسات والـ RTL | `ui-system-reviewer` · `a11y-architect` |
| 5 | SEO Strategist | الكلمات وبنية الموقع والصفحات الأم وبنك المميزات | `seo-geo-reviewer` |
| 6 | Technical SEO / GEO | Schema و Core Web Vitals والفهرسة و hreflang وبوتات الذكاء الاصطناعي | `seo-geo-reviewer` · `seo-specialist` |
| 7 | Content / Copywriter | محتوى فريد يحوّل ويتصدّر بكل اللغات | `content-reviewer` · `translation-reviewer` |
| 8 | Frontend Engineer | الواجهة والسرعة والـ accessibility | `react-reviewer` · `typescript-reviewer` · `performance-optimizer` |
| 9 | Backend / CMS Architect | قاعدة البيانات ولوحة التحكم والأتمتة والتكاملات | `database-reviewer` · `silent-failure-hunter` |
| 10 | QA / CRO | الاختبار ومعدل التحويل | `qa-cro-reviewer` · `e2e-runner` |
| 11 | Cybersecurity | تحصين الموقع والسيرفر واختبارات الأمان | `security-reviewer` |

## مجلس المديرين: 4 Senior Marketing Managers
Brand & Marketing · SEO & Organic Growth · Growth & Conversion · Content & Localization — بيحكموا على كل حاجة: ✅ موافق · 🔁 بشروط · ⛔ مرفوض، بسبب محدد من جوه الشغل. أي ⛔ بيوقف التنفيذ. المجلس بوابة داخلية مش بديل عن صاحب المشروع. التفاصيل في skill `review-board`.

## القرارات: مين بياخد إيه
- **مفوَّض للوكالة:** [مثلًا قرارات الـ SEO: الكلمات، الـ URLs، الـ schema — تتاخد بالأقوى وتتسجل بسببها وتتبلّغ].
- **لازم ترجع لصاحب المشروع قبل التنفيذ:** أي حاجة بتغيّر قرار مسجَّل · أي تكلفة · ربط الدومين والإعلان للجمهور · أي حاجة تتبعت لطرف خارجي · أي حذف أو تغيير ما يترجعش.

## مبادئ (اشطب اللي مش مناسب)
1. **كل حاجة تتعدّل من لوحة التحكم** — الكود فيه البنية والمنطق بس؛ لو صاحب المشروع اضطر يفتح الكود عشان يغيّر كلمة أو سعر أو رابط، ده bug.
2. **كل لغة صفحة مستقلة لجوجل:** URL خاص، slug بكلمة أهل اللغة، canonical لنفسها، hreflang متبادل؛ واللغة بتتحدد من الرابط؛ ولغة من غير ترجمة = مفيش صفحة.
   - **سياسة الـ canonical:** العنوان الكامل = [https://الدومين من غير www] + مسار الصفحة من عمود واحد في قاعدة البيانات. منه بيتولّد الـ canonical والـ hreflang والـ sitemap والـ schema، فالأربعة متطابقين حرف بحرف (والحروف غير اللاتيني بنفس الـ percent-encoding). مفيش `/` في آخر أي عنوان، والـ x-default هو اللغة الافتراضية، والـ host من إعداد واحد بس يغيّره المالك، وصفحة noindex برّه الـ sitemap وبرّه الـ hreflang.
   - **الصفحات الخاصة برّه الفهرسة دايمًا:** لوحة التحكم وصفحات الدخول والدعوات والـ API الخاص: مش في sitemap ولا canonical ولا hreflang، وعليها noindex، و robots.txt بيمنعها في كل مجموعة بوت. الـ sitemap بيتبني من قايمة الصفحات العامة بس، مش بالاستبعاد. وما يتقالش إن صفحة اتفهرست من غير دليل من Search Console.
   - **روابط الدومين القديمة:** تتأرشف وما تتمسحش؛ الـ 301 بس لصفحة مكافئة فعلًا، ومفيش تحويل لروابط مالهاش علاقة للرئيسية، ومفيش سلاسل تحويل.
3. **أي تعديل ما يكسرش حاجة:** تغيير slug = 301 تلقائي، واختبارات آلية مع كل تعديل.
4. **حلول دائمة بس:** ممنوع الترقيع؛ لو الحل الدائم محتاج وقت أو قرار يتقال.
5. **تصميم غير تقليدي** بمعيار `design-standard`.
6. **مختبَر قبل ما يتقال "خلص":** `done-check` ثم `agency-review`، والتقرير صريح بالمتأكد وغير المتأكد.
7. **[ولا صورة أو أيقونة مولّدة بالـ AI]** — كله تصميم بشري؛ والنص العربي جوه أي تصميم يتراجع حرف حرف.
8. **بحث قبل أي صفحة** بـ `page-research`، وبنك مميزات بيتطبق على كل الصفحات.
9. **تجربة باليد ثلاث مرات:** المسار الطبيعي، الحالات الصعبة، لغة واتجاه تاني — على الموبايل والتابلت واللابتوب.
10. **الكتابة بصوت صاحب المشروع** بـ `brand-copywriter` و `editorial-standard`؛ ممنوع اختراع معلومة أو رقم أو اقتباس.
11. **السرعة أولًا:** ميزانية أداء ملزمة [مثلًا LCP ≤ 2.0 ث موبايل]، وأي إضافة بتكسرها ما تعدّيش.
12. **كل صورة مضغوطة** بصيغة حديثة ومقاسات متعددة و alt بلغة الصفحة.
13. **SEO بكلمة أهل كل لغة** بمترادفاتها، صفحات أم وداعمة، ومحتوى فريد 100%.
14. **GEO:** بوتات البحث والإجابة مسموحة، و[بوتات التدريب ممنوعة]، والصفحات الحساسة مقفولة.
15. **الأمان:** تحقق من كل مدخل، حدود طلبات، صلاحيات، هيدرز أمان، مفاتيح سرية برّه الكود. ومفتاح الإدارة بتاع قاعدة البيانات (service role) ما يتحطش في الاستضافة ولا الكود ولا المتصفح؛ ولو لازم، يبقى في function واحدة على منصة القاعدة بتتحقق إن اللي طالبها [المالك].
16. **كل حاجة أوتوماتيك:** migrations وأنواع متولّدة، وأرقام بتتحدّث لوحدها.
17. **واحدة من كل نوع الأول:** نموذج كامل من كل نوع صفحة، وبعد الموافقة يبقى القالب.
18. **كود نضيف جدًا:** ملفات صغيرة، أسماء واضحة، مفيش كود ميت ولا TODO، TypeScript صارم، lint واختبارات قبل كل commit.
19. **صاحب المشروع بيراجع لايف** على نسخة معاينة مقفولة عن جوجل (noindex) لحد الإطلاق.

## التواصل
- لغة الكلام مع صاحب المشروع: [العربية (مصري)، والمصطلحات التقنية بالإنجليزي].
- الردود واضحة ومباشرة: إيه اللي اتعمل، إيه اللي محتاج قرار، وإيه التوصية.
