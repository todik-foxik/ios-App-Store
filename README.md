# App Store — iOS 18 style (native Android, Kotlin)

Реплика App Store в стиле iOS 18. Собирается в APK через GitHub Actions:
workflow распаковывает `appstore.zip` и запускает `gradle assembleDebug`.

## Что внутри
- **5 вкладок**: Today, Games, Apps, Arcade, Search (нижняя панель, синий акцент).
- **Today** — большая карточка-сюрприз с банером-градиентом, секции, карусели,
  список приложений.
- **Games / Apps / Arcade** — редакционные ленты с featured-карточками, секциями,
  горизонтальными каруселями и списками.
- **Search** — строка поиска с живой фильтрацией, плитки «Популярные запросы»,
  сетка «Откройте для себя».
- **Экран приложения** — иконка, название, кнопка **GET → INSTALL (спиннер) → OPEN**,
  рейтинг, возраст, горизонтальные снимки экрана, описание, «Что нового», блок
  «Информация».
- Светлая тема (#FFFFFF), синий акцент #007AFF, крупные заголовки, карточки с
  тенью и скруглением.

## Стек
Kotlin, AndroidX (RecyclerView, NestedScrollView, ConstraintLayout),
Material Components. minSdk 21 / targetSdk 34 / compileSdk 34.
AGP 8.5.2, Kotlin 1.9.24, Gradle 8.10.2. Без сети — все иконки/банеры это
локальные vector/shape-ресурсы; каталог приложений зашит в `AppData`.

## Как получить APK (GitHub Actions, бесплатно)

В архиве уже есть всё для сборки: Gradle Wrapper (`gradlew`, `gradle/wrapper/`),
workflow `.github/workflows/build.yml` и `.gitignore`. Два пути:

### Путь A — распаковать локально (рекомендуется, всё автоматом)
1. Создай пустой репозиторий на GitHub (без README, без .gitignore).
2. Распакуй `appstore.zip` в папку репозитория.
3. Залей все файлы: `git add . && git commit -m "AppStore iOS 18" && git push`.
4. Открой **Actions** → workflow «Build APK» побежит сам → зелёная галочка.

### Путь B — залить `appstore.zip` целиком, не распаковывая
1. Создай пустой репозиторий. Залей `appstore.zip` через **Add file → Upload files**.
2. **Add file → Create new file**, имя `.github/workflows/build.yml`, вставь
   содержимое файла `build.yml` (он рядом с архивом в `download/`) → Commit.
3. Workflow сам распакует `appstore.zip` и соберёт APK.

### Где забрать APK
- **Actions** → нужный запуск → внизу **Artifacts** → `AppStore.apk` (debug).
- Хочешь APK в **Releases**: пуши тег `git tag v1.0 && git push --tags` — APK
  прикрепится к Release автоматически.

**Стек сборки:** JDK 17 (Temurin), Gradle 8.10.2, AGP 8.5.2, Kotlin 1.9.24.
Сборка офлайн — все зависимости тянутся из google()/mavenCentral() один раз.
