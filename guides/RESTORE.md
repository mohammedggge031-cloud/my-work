# RESTORE — ترجّع كل حاجة على جهاز جديد

## أونلاين (الطريقة العادية)

```bash
git clone https://github.com/mohammedggge031-cloud/my-work.git ~/claude-toolkit
bash ~/claude-toolkit/bootstrap.sh
```

**`bootstrap.sh` بيعمل بالترتيب:**
1. **بيفحص الجهاز:** git و python3 و node و npm لازم يكونوا موجودين. أما uv و Xcode Command Line Tools فمحتاجهم بس لبرامج سطر الأوامر.
2. **بياخد نسخة احتياطية:** `settings.json` وقوايم الـ plugins بتتنسخ في `~/.claude/backups/toolkit-<الوقت>/`.
3. **بيشغّل `install.sh`:** الـ skills والـ agents والـ plugins اللي في `tools.txt`، كل واحدة من مصدرها على commit ثابت.
4. **بيشغّل `installers/drive-skills.sh`:** الـ skills اللي على Google Drive. كل ملف بيتنزّل من لينكه ويتطابق بالـ sha256.
5. **بيشغّل `installers/cli-tools.sh`:** FFmpeg و Whisper و yt-dlp. بناء FFmpeg بياخد حوالي 5 دقايق أول مرة.

بعدها:
- **اقفل Claude وافتحه تاني.**
- جوه Claude اكتب `/mcp` وسجّل دخول في 21st.
- لو هتستخدم أداة محتاجة مفتاح، شوف [CONFIGURATION.md](CONFIGURATION.md).

| الاختيار | بيعمل إيه |
|----------|-----------|
| `--with claude-mem` | ومعاها أداة اختيارية واحدة أو أكتر بالاسم (`--with claude-mem,napkin`). الأسماء والسبب في [INSTALLATION-REPORT.md](../INSTALLATION-REPORT.md) القسم 4 |
| `--with-optional` | ومعاها كل الأدوات اللي بتشتغل لوحدها (hooks) |
| `--no-cli` | من غير FFmpeg و Whisper و yt-dlp |
| `--offline` | من غير إنترنت، من النسخ المتأرشفة (تحت) |

## أوفلاين

```bash
bash ~/claude-toolkit/bootstrap.sh --offline
```

**بيعمل إيه:**
- كل skill أو plugin رخصته بتسمح بيتثبّت من `archives/vendor/`. وكل نسخة بتتطابق مع `MANIFEST.sha256` قبل ما تتفك.
- plugins Anthropic الخمسة بتتثبّت من نسختها المتأرشفة تحت اسم marketplace "toolkit-offline".

**اللي مش هيتثبّت أوفلاين:**
- **`web-design-guidelines`:** الـ repo بتاعها مالوش رخصة، فما اتأرشفتش.
- **skills الـ Drive:** بتتثبّت بس لو ملفاتها موجودة في `archives/local/`. الفولدر ده على الجهاز القديم بس، لأنه مش بيترفع. انسخه يدوي لو محتاجه.
- **برامج سطر الأوامر:** محتاجة PyPI وموقع FFmpeg.

## الأمان أثناء الاسترجاع

- **ما بيمسحش حاجة**، وما بيكتبش فوق skill أو agent ما ثبّتهوش هو. بيكتب جنبها "kept" وبيعدّي.
- **الإعدادات بتتضاف عليها بس:** `enabledPlugins` و `extraKnownMarketplaces` بيتضاف فيهم الجديد. أي قيمة انت حاططها بتفضل زي ما هي.
- **تشغيله مرة تانية آمن:** اللي متثبّت بنفس النسخة بيتعدّى.

## اتأكد إن الاسترجاع اشتغل

```bash
bash ~/claude-toolkit/tests/run-tests.sh
```

**ولو عايز تجرّب الاسترجاع كله** من غير ما تلمس جهازك:

```bash
bash ~/claude-toolkit/tests/restore-test.sh
```

ده بيشغّله في HOME مؤقت.

## ترجع للي كان قبل

1. **الإعدادات:** انسخ الملفات من `~/.claude/backups/toolkit-<الوقت>/` مكانها.
2. **الـ skills:** امسح اللي اتثبّت من الجايد. أسماءها متسجّلة في `~/.claude/toolkit-installed.txt`.
3. **برامج سطر الأوامر:**
   - امسح `uv tool uninstall yt-dlp openai-whisper pkgconf`.
   - وامسح `~/.local/opt/ffmpeg-8.1.4` و `~/.local/opt/x264`، ومعاهم الـ links بتاعتهم في `~/.local/bin`.
