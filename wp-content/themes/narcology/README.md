
# Тема WordPress: narcology

Минимальный каркас темы с SCSS (dart-sass) и сборкой через Yarn, примером шорткода и базовыми шаблонами.

## Установка
1. Скопируйте папку `narcology/` в `wp-content/themes/` вашего сайта.
2. В корне темы выполните:
   ```bash
   yarn install
   ```
3. Режим разработки (watch + source map):
   ```bash
   yarn dev
   ```
4. Продакшен сборка (minified):
   ```bash
   yarn build
   ```
5. Активируйте тему в админке WordPress (Внешний вид → Темы).

## Пример шорткода
В тексте записи/страницы вставьте:
```
[narcology_info text="Добро пожаловать в клинику!"]
```

## Полезные ссылки
- WordPress: https://wordpress.org/
- Шорткоды: https://wp-kama.ru/handbook/codex/shortcodes
- SCSS (Sass): https://sass-scss.ru/
- Yarn: https://yarnpkg.com/

> Исходники SCSS теперь находятся в `assets/scss/` (точка входа: `assets/scss/main.scss`).
