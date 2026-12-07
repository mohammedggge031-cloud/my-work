# documents — المستندات والمواقع المرجعية

الملفات نفسها مش هنا: ملفات Drive مالهاش رخصة، فهي محفوظة على الجهاز في `archives/local/`. هنا ملخص كل مستند، ومصدره، والـ sha256 بتاعه عشان تعرف إنه نفس الملف.

## مستندات Google Drive

| Drive ID | المستند | الخلاصة | sha256 (أول 16) |
|----------|---------|---------|-----------------|
| `1reOurTnXJJWrqBkoVlC0Hb2wOtHOYa1q` | PDF، 3 صفحات: "From A to Z" | برومبت واحد لـ Claude Code بيبني إعلان تجريبي لـ Amazon بالكود: 21 ثانية، بمقاسين 16:9 و 9:16، و 60 fps. فيه لينك affiliate لـ Higgsfield، ومكتوب إنه شغل تجريبي ومالوش علاقة بـ Amazon | `c607f707dea53030` |
| `13i_Pt9CTK8dvMvivCz3isaKrdsXmVUw2` | نص عربي: "Claude Creative Skills" | تعريف قصير بكل skill من skills الفيديو، وإزاي كل واحدة بتتشغّل | `508d413d4b75e76f` |
| `1v7jPeKOdOvD-D37I3PZb635tdIamfago` | PDF، 25 صفحة: "Viral Motion Reel Playbook" (عربي)، لعبد الرحمن بلال (@abdo.bell99) | طريقته في عمل ريلز موشن جرافيك كاملة بـ Claude، من المقطع الصوتي للفيديو والغلاف، ومعاه 6 skills مجانية. اللينكات اللي فيه اتتبعت، ومنها جت الملفات L1 و L2 و L3 | `4ec7d51a49f50e89` |
| `14RYXzew4aKOgY_WCzcO_ifnRjaExmvBm` (L1) | فيديو MP4 | مثال ناتج: 1920×1080، و 8 ثواني، و H.264 | `1f2148da6b7eb605` |
| `1WFbZuVH6FH-vvzgCgmrjsgzf-9IP12Xe` (L2) | نص: "كل البرومبتات" | البرومبتات اللي في الـ Playbook جاهزة للنسخ، وفيها أماكن بين [ ] تتملي | `12c70ec650500eeb` |
| `1sfAzWbYYfz7DqM5Wf2oxT7s6bGpNfm0-` (L3) | zip "Skills" | 6 skills و Prompts.txt. اتثبّت منهم 3، والـ 3 بتوع Instagram اتستبدلوا بالـ plugin الرسمي (MIT) | `889cc931cfcb3346` |

باقي ملفات Drive (D1 و D3 لحد D8) skills، ومتوصّفة في [INVENTORY.md](../INVENTORY.md) القسم 2.

### إزاي اتقروا

- **الـ PDFs:** اتطلّع منها النص بـ pypdf، واتقرا كامل.
- **الـ zips:** اتفكوا بسكريبت آمن في فولدر منفصل، واتقرا كل `SKILL.md` وكل سكريبت فيهم قبل التثبيت.
- **الفيديو:** اتفحص بـ ffprobe.

## مواقع ومراجع

| المرجع | إيه هو | اتعمل فيه إيه |
|--------|--------|---------------|
| [webild.io](https://www.webild.io/) | خدمة مدفوعة بتبني مواقع بالـ AI | مفيش حاجة تتثبّت: "Subscription required". وفي My Islam Academy بتتعارض مع قاعدة "ولا حاجة AI" |
| [hairline.lucasmarkes.com/skills](https://hairline.lucasmarkes.com/skills) | صفحة skills الـ hairline | اتثبّتوا من الـ repo بتاعهم |
| [astryx.atmeta.com/docs/getting-started](https://astryx.atmeta.com/docs/getting-started) | دوكس Astryx | الـ skill متأرشفة واختيارية، لكل مشروع لوحده |
| [wespreadjam/aeo-resources](https://github.com/wespreadjam/aeo-resources) | قايمة مصادر عن الظهور في إجابات الذكاء الاصطناعي (AEO) | لينك بس، لأنها من غير رخصة. مفيدة لشغل الـ GEO في My Islam Academy كقراءة |
| [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) | ملفات DESIGN.md لمواقع معروفة | متأرشفة في `archives/vendor/VoltAgent__awesome-design-md@7bbe41f49bf7.tar.gz` (MIT). مرجع، مش أداة |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | skills رسمية لـ Remotion | مرجع؛ Remotion نفسها بتتثبّت لكل مشروع |
