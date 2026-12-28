<p align="center"><img src="assets/banner.svg" alt="إتقان - itqan" width="100%"></p>

<p align="center"><b>العربية</b> · <a href="README.en.md">English</a></p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-e3b45c" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/Claude_Code-0f2a26" alt="Claude Code">
  <img src="https://img.shields.io/badge/ChatGPT_Codex-0f2a26" alt="ChatGPT Codex">
  <img src="https://img.shields.io/badge/Antigravity-0f2a26" alt="Google Antigravity">
</p>

<div dir="rtl">

مهارة لوكلاء البرمجة تنقل المهمة من الطلب إلى النشر، ولا تقول «تم» إلا بدليل من تشغيل حقيقي.

## التركيب

لـ Claude Code وCodex وAntigravity، على ماك أو لينكس:

</div>

```sh
git clone https://github.com/3bdALR7mann/itqan.git
cd itqan
./install.sh
```

<div dir="rtl">

افتح محادثة جديدة بعد التركيب.

<details>
<summary>خيارات تركيب أخرى</summary>

<br>

**أداة واحدة:** <code dir="ltr">./install.sh claude</code> لـ Claude Code، أو <code dir="ltr">./install.sh agents</code> لـ Codex وAntigravity.

**مشروع واحد:** انسخ مجلد <code dir="ltr">skills/itqan</code> إلى <code dir="ltr">.claude/skills/</code> أو <code dir="ltr">.agents/skills/</code> داخل المشروع.

**موقع Claude أو موقع ChatGPT:** جهّز الملف المضغوط بهذا الأمر من مجلد المشروع:

<div dir="ltr">

```sh
cd skills && zip -r ../itqan.zip itqan
```

</div>

ثم ارفع <code dir="ltr">itqan.zip</code>:

- **في Claude:** فعّل Code execution، وافتح Customize، ثم Skills، ثم علامة الزائد، ثم Create skill، ثم Upload a skill.
- **في ChatGPT:** افتح Plugins، ثم Skills، ثم Add، ثم Upload from your computer. لا يظهر هذا الخيار في كل الاشتراكات، والبديل هو Codex.

</details>

## الاستخدام

اكتب طلبك بشكل عادي، أو استدعِ المهارة باسمها:

| الأداة | الاستدعاء |
|---|---|
| Claude Code | <code dir="ltr">/itqan</code> |
| Codex | <code dir="ltr">$itqan</code> |
| Antigravity | <code dir="ltr">/itqan</code> |

أمثلة:

- «ابنِ صفحة تسجيل دخول برقم الجوال»
- «راجع هذه الشاشة، شكلها صح؟»
- «اكتب لي برومبت لـ Codex يضيف الوضع الداكن»
- «هذا تقرير الوكيل، ما الخطوة التالية؟»

## كيف تعمل؟

| المرحلة | ما يحدث |
|---|---|
| **1. البناء** | يقرأ المشروع، ويسأل كل أسئلته مرة واحدة، ويشتغل في فرع منفصل |
| **2. المعاينة** | يشغّل التطبيق ببيانات تجريبية، ويجرب كل جزء تغيّر |
| **3. المراجعة** | يفحص 8 محاور ويحكم: ناجح، أو ناجح مع تحسينات، أو مرفوض |
| **4. الإصلاح** | يعرف سبب المشكلة قبل تعديلها، ثم يعيد الفحص |
| **5. الدمج والنشر** | لا يدمج إلا النسخة التي تمت مراجعتها، وبإذنك |

المهام الصغيرة، مثل تغيير لون أو نص، تتم مباشرة بدون هذه المراحل.

إذا طلبت برومبت بدل التنفيذ، تكتب لك المهارة برومبت جاهزًا للنسخ إلى وكيل آخر.

## مثال

طلبنا مراجعة دالة تحسب إجمالي سلة. كل اختباراتها ناجحة، لكنها تطرح نسبة الخصم كمبلغ ثابت:

</div>

```js
return sum - discountPercent;
```

<div dir="rtl">

هذا مختصر من رد Claude Code:

> **الحكم: مرفوض**
>
> الدالة تطرح نسبة الخصم كمبلغ ثابت بدل نسبة مئوية، والاختبار الناجح لا يثبت شيئًا عن الحساب.

وصل Codex وAntigravity إلى الحكم نفسه في التجربة نفسها.

## الأمان

- تطلب إذنك قبل الدمج أو الرفع أو النشر أو حذف شغلك.
- لا تقرأ كلمات السر أو المفاتيح ولا تنسخها إلا بموافقتك.
- لا تحدّث نفسها من الإنترنت.

> **ملاحظة:** هذه تعليمات يتبعها الوكيل وليست قفلًا تقنيًا. أبقِ طلب الموافقات مفعّلًا في أداتك.

## الملفات

| الملف | المحتوى |
|---|---|
| [SKILL.md](skills/itqan/SKILL.md) | المراحل والقواعد |
| [prompts.md](skills/itqan/references/prompts.md) | قوالب البرومبت وبطاقة نقل العمل بين المحادثات |
| [review.md](skills/itqan/references/review.md) | محاور المراجعة وشكل التقرير |

تعليمات المهارة مكتوبة بالعربية، وترد بلغة المستخدم.

## الرخصة

المشروع مرخّص برخصة [MIT](LICENSE).

</div>
