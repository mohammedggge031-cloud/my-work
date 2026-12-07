# PROJECT-INTEGRATION — أنهي أداة لأنهي مشروع

كل الأدوات متثبّتة على مستوى الجهاز، فهي متاحة في أي مشروع. ده مش معناه إن كل مشروع لازم يستخدمها. **قواعد كل مشروع (ملف `CLAUDE.md` بتاعه) أقوى من أي skill خارجية.**

## My Islam Academy

**القاعدة 7 في المشروع:** ممنوع أي صورة أو فيديو أو أيقونة معمولة بالـ AI.

| الأداة | في المشروع ده |
|--------|---------------|
| skills الفيديو من Drive (14) | ❌ ممنوعة: كلها توليد صور وفيديو بالـ AI |
| `hallmark`: توليد الصور | ❌ ممنوع |
| `hallmark`: sloplint (فحص علامات "شكل الـ AI" في الصفحة) | ✅ ينفع، كمراجعة استشارية جنب `design-standard` |
| `banana-claude` | ❌ ممنوع |
| `unslop` و `marketing-skills` | ✅ استشارية؛ `editorial-standard` و `brand-copywriter` هما اللي يحكموا |
| `security-audit` (Cloudflare) | ✅ مفيدة جنب `security-review` و agent `security-reviewer` |
| `anatomy` | ✅ ينفع لرسومات شرح تقنية، بشرط تتراجع بـ `design-standard` |
| `founder-skill` و `youtube-agent` و `linkedin-agent` و `instagram-agent` | ⏭ مش للموقع؛ ممكن للتسويق بعد الإطلاق بقرار صاحب المشروع |
| `napkin` و `astryx` و `ponytail` و `impeccable` | ⏭ مش متفعّلة: محتاجة قرار صاحب المشروع (بتشتغل لوحدها أو بتغيّر الـ design system) |
| Remotion و HyperFrames | ⏭ مش مستخدمة؛ أي فيديو للمشروع لازم يتعمل يدوي من غير AI |

**على مستوى المشروع:** `taste-skill` و `ui-ux-pro-max` و `21st` كانوا متثبّتين قبل كده، وفضلوا زي ما هم. **ما اتضافش للمشروع أي حاجة جديدة.**

## Alhamd Academy

ما اتلمسش. أي أداة جديدة ليه بتتقرر جوه جلسته، بقواعده هو، ومن غير خلط مع My Islam Academy.

## مشروع فيديو جديد

```bash
mkdir my-video && cd my-video
bash ~/claude-toolkit/new-project.sh
npx hyperframes@0.10.17 init my-video     # أو: npx create-video@4.0.548
```

skills الـ Drive بتشتغل في فولدر `projects/` جوه المشروع اللي انت فيه.

## مشروع بيستخدم Astryx

```bash
bash ~/claude-toolkit/install.sh --project /path/to/project --with-optional
```

- الأمر ده بيثبّت في المشروع ده بس كل الأدوات المتعلّمة اختياري. يعني `astryx` ومعاها `napkin` و `ponytail` و `impeccable` و `claude-seo` و `banana-claude`.
- **بعد التثبيت:** اقفل في إعدادات المشروع (`.claude/settings.json` ← `enabledPlugins`) أي plugin مش عايزه هناك.
- **بعدها:** `npx @astryxdesign/cli` جوه المشروع.
