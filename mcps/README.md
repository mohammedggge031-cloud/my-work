# mcps — سيرفرات MCP

السيرفرات اللي جاية مع plugins بتتثبّت لوحدها مع `install.sh`. والموصّلات اللي مربوطة بحسابك أو بالجهاز متوصّفة في [connectors.md](../connectors.md).

| السيرفر | جاي مع | الحالة على الجهاز (2026-12-07) | محتاج منك |
|---------|--------|-------------------------------|-----------|
| playwright | plugin `playwright` | connected | ولا حاجة |
| claude-mem (mcp-search) | plugin `claude-mem` | connected | ولا حاجة؛ بيشغّل worker في الخلفية |
| 21st | plugin `21st` | needs-auth | `/mcp` ← 21st ← تسجيل دخول. ده بديل `21st-dev/magic-mcp` القديم |
| hyperframes | plugin `hyperframes` | — (skills بس، من غير سيرفر MCP) | ولا حاجة |

**ما اتثبّتش:**
- **sellbird:** بيبعت إيميلات وبيشغّل برنامج في الخلفية، ورخصته AGPL.
- **pixel-agents:** إضافة VS Code و hooks.
- السبب بالتفصيل في [INSTALLATION-REPORT.md](../INSTALLATION-REPORT.md).

**اتأكد من الحالة:** `bash tests/run-tests.sh`. الاختبار رقم 1 بيكتب حالة كل سيرفر زي ما Claude Code شايفها.
