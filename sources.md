# المصادر الأساسية — للتحديث

<!-- الملف ده بيتكتب لوحده من tools.txt بـ bash guide.sh — ما تعدّلش فيه باليد. -->

كل أداة في الجايد جاية من واحد من المصادر دي.

**عشان تحدّث:**
- **أسهل طريقة:** قول لـ Claude "شوف التحديثات في الجايد بتاعي". الـ skill اللي اسمها `my-toolkit` بتشوف كل مصدر اتغيّر فيه إيه، وتقولّك، وتحدّث اللي توافق عليه وترفعه.
- **باليد:** اضغط "إيه الجديد" قدام المصدر. لو فيه تغيير عايزه: حط الـ commit الجديد مكان القديم في سطور المصدر ده في `tools.txt`، وبعدين `bash guide.sh` و `bash install.sh`.

## Skills و Agents — مثبّتة على نسخة محددة

| المصدر | بناخد منه | النسخة المثبّتة | إيه الجديد |
|--------|-----------|-----------------|------------|
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 12 skill | `0f2e23b` | [قارن بآخر نسخة](https://github.com/emilkowalski/skills/compare/0f2e23b32bb1265e84cff8d3e75785fec953fb1b...HEAD) |
| [affaan-m/ECC](https://github.com/affaan-m/ECC) | 16 skill · 9 agent | `d2ef268` | [قارن بآخر نسخة](https://github.com/affaan-m/ECC/compare/d2ef2680594f9a17526a6e1a2e18b3d242c5d17b...HEAD) |
| [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills) | 11 skill | `560b762` | [قارن بآخر نسخة](https://github.com/sickn33/agentic-awesome-skills/compare/560b762c309d6b96315855d7968727d3bca7df20...HEAD) |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | 1 skill | `1a2c79d` | [قارن بآخر نسخة](https://github.com/vercel-labs/agent-skills/compare/1a2c79d4e6c4a2283dc2c614b6538cbe1ed5ca62...HEAD) |

## Plugins — بتتحدّث من جوه Claude

النسخة بيحددها الـ marketplace. للتحديث: جوه Claude اكتب `/plugin` ← Marketplaces ← اختار المصدر ← Update.

| المصدر | الـ plugins |
|--------|-------------|
| [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) | `frontend-design`، `code-review`، `code-simplifier`، `playwright`، `mcp-server-dev` |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `taste-skill` |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `ui-ux-pro-max` |
| [21st-dev/claude-code-plugin](https://github.com/21st-dev/claude-code-plugin) | `21st` |
| [AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo) | `claude-seo` |
| [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) | `claude-mem` |
| [AgriciDaniel/banana-claude](https://github.com/AgriciDaniel/banana-claude) | `banana-claude` |
