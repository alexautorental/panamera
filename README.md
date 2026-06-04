# Porsche Panamera — подбор цвета (Color Assistant)

Интерактивный подборщик цвета кузова Porsche Panamera для клиентов.
Открывается на телефоне без установки, без логина, без пароля.

## 🔗 Публичная ссылка (live)

**https://alexautorental.github.io/panamera/**

Прямой deep-link на конкретный цвет и ракурс:
`https://alexautorental.github.io/panamera/#color=pts-yachting-blue-metallic&view=front-left`

## Что внутри

- 81 цвет, 6 ракурсов (передний 3/4, бок, задний 3/4, сверху, спереди, сзади).
- 16 заводских цветов — точные Porsche factory renders.
- 60 PTS + 5 popular — canvas-preview с маской кузова (фон/стекло/диски не перекрашиваются).
- Фильтры (Factory / PTS / Синие / Зелёные / Красные / Серые / Тёмные / Popular / Избранное), поиск, лента цветов.
- Избранное (localStorage), fullscreen, «Поделиться» (нативный share на телефоне), копирование выбора.
- URL-hash сохраняет цвет и ракурс → ссылку можно слать в Telegram.

## Структура

- `public/index.html` — приложение (данные инлайн, без внешних запросов к API).
- `public/panamera_official_assets/` — заводские рендеры + swatches.
- `public/panamera_google_assistant_assets/` — base-рендеры, маски, swatches для PTS/popular.
- `.github/workflows/pages.yml` — авто-деплой папки `public/` на GitHub Pages при push в `main`.
- `firebase.json`, `.firebaserc.example`, `deploy_after_login.sh` — опциональный деплой на Firebase Hosting.

## Обновить сайт

```bash
# отредактировать public/index.html (или ассеты), затем:
git add -A && git commit -m "update" && git push
# GitHub Actions сам пересоберёт и выложит за ~20 сек
```

## Кастомный домен panamera.ai-sasha.com (опционально)

1. В Cloudflare DNS добавить CNAME: `panamera` → `alexautorental.github.io` (Proxy status: DNS only / серое облако).
2. Привязать домен к Pages:
   ```bash
   gh api -X PUT repos/alexautorental/panamera/pages -f cname=panamera.ai-sasha.com
   echo "panamera.ai-sasha.com" > public/CNAME && git add -A && git commit -m "custom domain" && git push
   ```
3. Дождаться выпуска сертификата (несколько минут). github.io-ссылка продолжает работать.
