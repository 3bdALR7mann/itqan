# إتقان · itqan

مهارة لوكلاء البرمجة تنقل المهمة من الطلب إلى النشر، ولا تقول «تم» إلا بدليل من تشغيل حقيقي. تعمل على Claude وChatGPT (Codex) وGoogle Antigravity.

*An Arabic-first agent skill that takes a coding task from request to release, with evidence at every step. Works in Claude, ChatGPT (Codex) and Google Antigravity. It replies in your language.*

## ماذا تفعل؟

| المرحلة | ما يحدث |
|---|---|
| 1. البناء | يقرأ المشروع، ويسأل كل أسئلته مرة واحدة، ويشتغل في فرع منفصل |
| 2. المعاينة | يشغّل التطبيق ببيانات تجريبية ويجرب كل جزء تغيّر |
| 3. المراجعة | يفحص 8 محاور ويعطي حكمًا: ناجح، أو ناجح مع تحسينات، أو مرفوض |
| 4. الإصلاح | يعرف سبب المشكلة قبل تعديلها، ثم يعيد الفحص |
| 5. الدمج والنشر | لا يدمج إلا النسخة التي تمت مراجعتها، وبإذنك |

المهام الصغيرة، مثل تغيير لون أو نص، تتم مباشرة بدون هذه المراحل.

ولها طريقتان:

- **منفّذ:** الوكيل يشتغل على مشروعك بنفسه.
- **موجّه:** يكتب لك برومبت جاهزًا تنسخه لوكيل ثانٍ.

## التركيب

### Claude Code وCodex وAntigravity

```sh
git clone https://github.com/3bdALR7mann/itqan.git
cd itqan
./install.sh
```

ينسخ المهارة إلى `~/.claude/skills` لـ Claude Code، وإلى `~/.agents/skills` لـ Codex وAntigravity. افتح محادثة جديدة بعد التركيب.

لأداة واحدة: `./install.sh claude` أو `./install.sh agents`.

لمشروع واحد فقط، انسخ مجلد `skills/itqan` إلى `.claude/skills/` أو `.agents/skills/` داخل المشروع.

### موقع Claude وموقع ChatGPT

جهّز الملف المضغوط أولًا:

```sh
cd skills && zip -r ../itqan.zip itqan
```

- **Claude:** فعّل Code execution، ثم افتح Customize ← Skills ← ‎+‎ ← Create skill ← Upload a skill، وارفع `itqan.zip`.
- **ChatGPT:** افتح Plugins ← Skills ← Add ← Upload from your computer. الرفع لا يظهر في كل الاشتراكات. إذا لم يظهر عندك، فاستخدم Codex بالطريقة الأولى.

## الاستخدام

اكتب طلبك بشكل عادي، أو استدعِ المهارة باسمها:

| الأداة | الاستدعاء |
|---|---|
| Claude Code | `/itqan` |
| Codex | `$itqan` |
| Antigravity | `/itqan` |

أمثلة:

- «ابنِ صفحة تسجيل دخول برقم الجوال»
- «اكتب لي برومبت لـ Codex يضيف الوضع الداكن»
- «راجع هذه الشاشة، شكلها صح؟»
- «هذا تقرير الوكيل، ما الخطوة التالية؟»

## الأمان

- لا تدمج ولا ترفع ولا تنشر ولا تحذف شغلك إلا بإذن صريح.
- لا تقرأ كلمات السر أو المفاتيح ولا تنسخها.
- لا تحدّث نفسها من الإنترنت. التحديث يكون عندما تشغّله أنت.

هذه تعليمات يتبعها الوكيل وليست قفلًا تقنيًا، فأبقِ صلاحيات الموافقة مفعّلة في أداتك.

## الملفات

```
skills/itqan/
├── SKILL.md                 المراحل والقواعد
└── references/
    ├── prompts.md           قوالب البرومبت وبطاقة التسليم
    └── review.md            محاور المراجعة وشكل التقرير
install.sh                   التركيب
```

## الفكرة

مستوحاة من أسلوب العمل في مستند The Canonical Cadence. النص هنا مكتوب من جديد، ومبسّط ليناسب أي مشروع.

## الرخصة

[MIT](LICENSE)
