# CONFIGURATION — الإعدادات والمفاتيح

الأدوات كلها بتشتغل من غير أي مفتاح، **ما عدا** الحاجات اللي في الجدول. المفاتيح عمرها ما بتتكتب في الـ repo: الأسماء بس في [configurations/.env.example](../configurations/.env.example)، والقيم بتحطها انت على جهازك.

| الأداة | محتاجة إيه | فين تتحط | مجاني؟ |
|--------|-------------|----------|--------|
| سيرفر 21st (MCP) | تسجيل دخول | جوه Claude: `/mcp` ← 21st ← Authenticate | فيه مستوى مجاني |
| `hallmark`: توليد الصور | `TOGETHER_API_KEY` | متغير بيئة | مدفوع؛ وممنوع في My Islam Academy |
| `banana-claude` (اختياري) | مفتاح Gemini API | متغير بيئة، حسب الـ README بتاعه | مدفوع؛ وممنوع في My Islam Academy |
| skills الفيديو من Drive | حسابات Seedance و Kling و Veo و ElevenLabs و Suno و Higgsfield | جوه كل خدمة على موقعها. الـ skill بتكتب البرومبت وانت بتلصقه هناك | مدفوعة |
| `3d-animation` ← `voice.py` | إنترنت (edge-tts) | مفيش مفتاح | مجاني، بس النص بيتبعت لـ Microsoft |
| Remotion | رخصة شركة لو الشركة أكبر من 3 أشخاص | [remotion.pro](https://www.remotion.pro) | حسب الحجم |

## فين تحط المفتاح

الطريقة الأبسط على الماك: سطر في `~/.zshrc`.

```bash
export TOGETHER_API_KEY="..."
```

- **ممنوع:** تحطه في أي ملف جوه `~/claude-toolkit`، أو في `settings.json` اللي ممكن يتنسخ.
- **بعد ما تحطه:** اقفل الـ Terminal و Claude وافتحهم تاني.

## إعدادات Claude

[configurations/settings.example.json](../configurations/settings.example.json) فيه شكل الإعدادات اللي `install.sh` بيضيفها: الـ marketplaces والـ plugins المتفعّلة. ده للقراءة بس، لأن السكريبت بيكتب الإعدادات لوحده. وفي الملف ده مفيش أي حاجة شخصية.

## أداة لمشروع واحد بس

```bash
bash ~/claude-toolkit/install.sh --project /path/to/project
```

الأمر ده بيثبّت في `/path/to/project/.claude` بدل `~/.claude`. وتفاصيل كل مشروع في [PROJECT-INTEGRATION.md](PROJECT-INTEGRATION.md).
