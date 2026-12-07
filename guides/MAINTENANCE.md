# MAINTENANCE — التحديث والصيانة

## تحديث أداة

1. **شوف الجديد في المصدر:** اللينكات في [sources.md](../sources.md).
2. **اقرا التغيير قبل ما تاخده:** فيه hooks جديدة؟ سكريبت بيبعت بيانات؟ الرخصة اتغيّرت؟
3. **حدّث الـ commit:**
   - **skill:** حط الـ commit الجديد (40 حرف) في العمود الخامس في `tools.txt`.
   - **plugin:** الـ marketplace بيجيب آخر نسخة لوحده.
4. **حدّث النسخ المتأرشفة** لو الرخصة لسه بتسمح: اعمل الأرشيف الجديد في `archives/vendor/`، وامسح القديم، وحدّث `MANIFEST.sha256` و `SOURCES.txt` (القسم الأخير في [archives/README.md](../archives/README.md)).
5. **شغّل بالترتيب:**
   - `bash install.sh`
   - `bash guide.sh` (بيحدّث جداول الـ README و `sources.md`)
   - `bash tests/run-tests.sh`
6. **الفحص الأمني في [SECURITY.md](../SECURITY.md)، وبعدها commit و push.**

## ملف Drive اتغيّر

- `drive-skills.sh` بيوقف وبيقول إن الـ sha256 مش مطابق. **ده مقصود.**
- **الخطوات:**
  1. نزّل الملف الجديد.
  2. اقراه.
  3. لو تمام، حط الـ sha256 الجديد في `installers/drive-skills.txt`.

## برامج سطر الأوامر

- **النسخ:** ثابتة في `installers/cli-tools.sh` و `tools/cli-tools.txt`.
- **للتحديث:** غيّر الرقم في الاتنين، وشغّل `bash installers/cli-tools.sh`.
- **FFmpeg:** بيتبني من جديد بس لو مفيش ffmpeg فيه libx264. فقبل ما تبني نسخة جديدة، امسح الـ link القديم من `~/.local/bin`.

## كل شهر

- [ ] `bash tests/run-tests.sh`، وكل الاختبارات لازم تبقى PASS.
- [ ] `bash tests/restore-test.sh`: بيتأكد إن الاسترجاع لسه شغال مع آخر نسخة من Claude Code.
- [ ] راجع [INVENTORY.md](../INVENTORY.md): فيه أداة اتشالت من مصدرها أو رخصتها اتغيّرت؟
- [ ] الفحص الأمني.

## إضافة أداة جديدة

- **الطريقة الأسهل:** قول لـ Claude "ضيف دي على الجايد بتاعي: [اللينك]". الـ skill `my-toolkit` بتمشي الخطوات.
- **يدوي:** سطر جديد في `tools.txt` (أو في `installers/drive-skills.txt` لو الأداة ملف Drive)، وبعدها نفس خطوات التحديث.
