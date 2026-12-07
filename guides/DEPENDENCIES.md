# DEPENDENCIES — مين محتاج مين

```text
bootstrap.sh
├── install.sh ───────────── git، python3، Claude Code (للـ plugins)
│   ├── tools.txt            كل سطر = أداة من مصدرها على commit ثابت
│   └── archives/vendor/     مع --offline بس
├── installers/drive-skills.sh ── python3، إنترنت (Google Drive) أو archives/local/
│   └── installers/drive-skills.txt   اللينكات والـ sha256
└── installers/cli-tools.sh ── uv، Xcode Command Line Tools
    ├── pkgconf (uv)          ← بناء FFmpeg
    ├── x264 (من المصدر)      ← FFmpeg
    ├── FFmpeg n8.1.4         ← cartoon-episodes، 3d-animation، Remotion، HyperFrames
    ├── openai-whisper (uv)   ← 3d-animation (توقيت الكلام)، أي تفريغ صوت
    └── yt-dlp (uv)           ← skills بتحلل فيديوهات مرجعية
```

## الـ skills اللي محتاجة برامج

| الـ skill / الـ plugin | محتاجة |
|------------------------|--------|
| `cartoon-episodes` | FFmpeg (libx264)، bash |
| `3d-animation` | FFmpeg، python3، Whisper؛ و `voice.py` محتاج edge-tts (`uv run --with edge-tts`) |
| `documentary` و `commercial-pipeline` و `motion-design` و skills الـ Creative Formats | FFmpeg للتجميع؛ والتوليد في خدمات مدفوعة برّه |
| `arabian-motion-video-director` | node، Chrome، FFmpeg |
| `hyperframes` | node 22+، FFmpeg، Chrome headless (بينزل لوحده) |
| `anatomy` | node (للبناء)، متصفح للعرض |
| `security-audit` | node (الـ validators) |
| `founder-skill` | python3 |
| `youtube-agent` | python3؛ وبعض الأدوات بتستخدم yt-dlp |
| `hallmark` | node؛ والصور محتاجة `TOGETHER_API_KEY` |
| `taste-skill` | node 22+، Chrome |
| `astryx` | node، و `@astryxdesign/cli` جوه المشروع |
| سيرفر 21st | node، وتسجيل دخول |
| `claude-mem` | node/bun، وبيشغّل worker في الخلفية |

## الترتيب

1. **FFmpeg لازم ييجي قبل skills الفيديو.** `bootstrap.sh` بيثبّته في الآخر، بس ده مش مشكلة: الـ skills ما بتحتاجهوش غير وقت ما تشتغل، مش وقت التثبيت.
2. **Claude Code لازم يكون موجود قبل الـ plugins.** لو مش موجود، `install.sh` بيكتب الإعدادات بس، و Claude بيعرض تثبيت الـ plugins أول ما يفتح.
