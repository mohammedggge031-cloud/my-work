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
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | 1 skill | `c1c8a8c` | [قارن بآخر نسخة](https://github.com/cloudflare/security-audit-skill/compare/c1c8a8c1471069fb0e188eeaff69b8e8db6564a8...HEAD) |
| [wheresryan22/anatomy](https://github.com/wheresryan22/anatomy) | 1 skill | `1482e84` | [قارن بآخر نسخة](https://github.com/wheresryan22/anatomy/compare/1482e8469b0a9e0d8cc18ea2740a01423d29ae80...HEAD) |
| [lucasmarkes/hairline](https://github.com/lucasmarkes/hairline) | 2 skill | `034f4bf` | [قارن بآخر نسخة](https://github.com/lucasmarkes/hairline/compare/034f4bf9902c6adcf3cf39d82f85e6010cb4e094...HEAD) |
| [blader/napkin](https://github.com/blader/napkin) | 1 skill | `27fa60a` | [قارن بآخر نسخة](https://github.com/blader/napkin/compare/27fa60a895de4383b26a539136bc983155cb979c...HEAD) |
| [meta/astryx](https://github.com/meta/astryx) | 1 skill | `08c8090` | [قارن بآخر نسخة](https://github.com/meta/astryx/compare/08c80908b90bec71353fd87a674721680fe4682a...HEAD) |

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
| [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) | `marketing-skills` |
| [Jakeschincariol/founder-skill](https://github.com/Jakeschincariol/founder-skill) | `founder-skill` |
| [Jakeschincariol/youtube-agent-skill](https://github.com/Jakeschincariol/youtube-agent-skill) | `youtube-agent` |
| [Jakeschincariol/linkedin-agent-skill](https://github.com/Jakeschincariol/linkedin-agent-skill) | `linkedin-agent` |
| [Jakeschincariol/instagram-agent-skill](https://github.com/Jakeschincariol/instagram-agent-skill) | `instagram-agent` |
| [heydamir/unslop](https://github.com/heydamir/unslop) | `unslop` |
| [nutlope/hallmark](https://github.com/nutlope/hallmark) | `hallmark` |
| [haydenschmitty/floorplan](https://github.com/haydenschmitty/floorplan) | `floorplan` |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `mattpocock-skills` |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | `hyperframes` |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `ponytail` |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `impeccable` |
