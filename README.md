# Porsche Panamera — подбор цвета (Color Assistant)

Интерактивный подборщик цвета кузова Porsche Panamera для клиентов.
Открывается на телефоне без установки, без логина, без пароля.

## 🔗 Публичная ссылка (live)

**https://alexautorental.github.io/panamera/**

Прямой deep-link на конкретный цвет и ракурс:
`https://alexautorental.github.io/panamera/#color=pts-yachting-blue-metallic&view=side`

## Что внутри

- 81 цвет, все 6 ракурсов доступны для каждого цвета.
- 17 заводских/официальных цветов — точные Porsche Panamera factory renders во всех 6 ракурсах (Crayon использует тот же Porsche-код 3H, что и Chalk/Kreide).
- Vanadium Grey Metallic / Vanadiumgraumetallic добавлен в Factory как цвет актуальной 911; для Panamera строится во всех 6 ракурсах через base+mask render, потому что точный Panamera PRS-render для 1H/M7B не найден.
- 59 PTS цветов — официальный Porsche Paint to Sample Panamera side-render плюс generated preview для остальных ракурсов.
- 1 PTS AI reference и 3 AI reference — reference side preview плюс generated preview для остальных ракурсов, пока нет подтвержденного Porsche Panamera render.
- Фильтры (Factory / PTS / Синие / Зелёные / Красные / Серые / Тёмные / Popular / Избранное), поиск, лента цветов.
- Избранное (localStorage), fullscreen, «Поделиться» (нативный share на телефоне), копирование выбора.
- URL-hash сохраняет цвет и ракурс → ссылку можно слать в Telegram.

## Структура

- `public/index.html` — приложение (данные инлайн, без внешних запросов к API).
- `public/panamera_official_assets/` — заводские рендеры + swatches.
- `public/panamera_google_assistant_assets/` — официальные PTS renders, base-рендеры, маски, swatches для PTS/popular.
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
