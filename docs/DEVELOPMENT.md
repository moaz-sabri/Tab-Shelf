# التطوير — Tab Shelf

## الأوامر
```bash
npm install
npm run dev        # بناء + مراقبة + http://127.0.0.1:8009
```
البناء يكتب في `public/`: حمّل **`public/`** كإضافة غير مضغوطة (`chrome://extensions` ← Load unpacked). للنشر في المتاجر: `npm run package` ← `release/tab-shelf-extension-<version>.zip` (بلا ملفات الخادم)، بجانب زيب الخادم. الخادم لا يلزم إلا للحساب:
```bash
docker compose up -d --build && docker compose exec app-009 composer test
```

## أين أضيف
| الشيء | المكان |
|---|---|
| نص واجهة | `src/i18n/*.json` ثم `t("key")` |
| أنماط | `src/sass/app.scss` بعد `@import "foundation/index"` |
