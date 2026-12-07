# COMPATIBILITY — بيشتغل على إيه

اتجرّب على: macOS 26 (Darwin 25.6)، Apple Silicon (arm64)، Claude Code الجاي مع تطبيق Claude على الكمبيوتر، node 26.13، python 3.13، uv 0.13.6، git 2.50.1.

| الجزء | macOS Apple Silicon | macOS Intel | Linux | Windows |
|-------|---------------------|-------------|-------|---------|
| `install.sh` (skills و agents و plugins) | ✅ اتجرّب | متوقع يشتغل (bash و git بس) | متوقع يشتغل | عن طريق WSL بس |
| `installers/drive-skills.sh` | ✅ اتجرّب | متوقع | متوقع (python3) | WSL |
| `installers/cli-tools.sh` | ✅ اتجرّب | متوقع (البناء من المصدر) | محتاج gcc و make و nasm | ❌ |
| `bootstrap.sh` | ✅ اتجرّب | متوقع | متوقع | WSL |
| `tests/run-tests.sh` | ✅ اتجرّب | متوقع | اختبار Whisper بيستخدم `say` بتاع الماك | ❌ |
| skills الـ Drive (`assemble.sh` و `edit.py`) | ✅ | متوقع | متوقع | WSL |
| Remotion و HyperFrames | ✅ (Chrome headless بينزل لوحده) | متوقع | متوقع | متوقع |

**"متوقع" معناها ما اتجرّبش على الجهاز ده.** لو هتستخدمه على جهاز تاني، شغّل `tests/run-tests.sh` هناك.

## اللي لازم يكون موجود

| الأداة | ليه | لو مش موجودة |
|--------|-----|---------------|
| git | تنزيل المصادر | الماك بيعرض تثبيت Command Line Tools أول مرة |
| python3 | قراءة الإعدادات وتعديلها، وفك ملفات Drive | جاي مع Command Line Tools |
| node و npm | Remotion و HyperFrames و Astryx وبعض الـ plugins | [nodejs.org](https://nodejs.org) |
| uv | Whisper و yt-dlp و pkgconf | [docs.astral.sh/uv](https://docs.astral.sh/uv/) |
| Xcode Command Line Tools | بناء FFmpeg و x264 | `xcode-select --install` |
| Claude Code | تثبيت الـ plugins | جوه تطبيق Claude؛ والسكريبت بيلاقيه لوحده |

## Claude Code

- الـ plugins بتتثبّت بأمر `claude plugin`.
- لو `claude` مش في الـ PATH، السكريبت بيدوّر عليه جوه تطبيق Claude: `~/Library/Application Support/Claude/claude-code/<version>/.../claude`.
- ولو عايز نسخة معيّنة: `CLAUDE_BIN=/path/to/claude bash install.sh`.
