---
Title: "Практическая работа №12: Управление ресурсами и ассетами в приложениях на Flutter"
Discipline: "Разработка мобильных приложений"
Tags: [flutter, assets, resources, images, svg, lottie, fonts, rootbundle, fluttergen, precache]
---

# 📋 ПРАКТИЧЕСКАЯ РАБОТА №12 @flemixyt: "Ресурсы приложения во Flutter (Assets, Fonts, Media, Bundle)"

> [!NOTE]
> **Цель работы:** Освоить подсистему работы со статическими ресурсами (AssetBundle) во Flutter. Научиться подключать и масштабировать растровую графику с учетом плотности экранов (`1.0x`, `2.0x`, `3.0x`), интегрировать векторные форматы (SVG) и анимации Lottie, настраивать кастомную типографику, считывать локальные конфигурационные файлы и бинарные данные через `rootBundle`, применять предзагрузку (`precacheImage`) и внедрять типобезопасную кодогенерацию ассетов (`FlutterGen`).

---

## 📋 Содержание

1. [Подсистема AssetBundle и механизм сборки ресурсов](#1-подсистема-assetbundle-и-механизм-сборки-ресурсов)
2. [Тема 1. Растровая графика и учет плотности экранов (Density-aware Assets)](#тема-1-растровая-графика-и-учет-плотности-экранов-density-aware-assets)
3. [Тема 2. Векторная графика (SVG) и микро-анимации Lottie](#тема-2-векторная-графика-svg-и-микро-анимации-lottie)
4. [Тема 3. Типографика: шрифты, начертания и кастомные иконки](#тема-3-типографика-шрифты-начертания-и-кастомные-иконки)
5. [Тема 4. Текстовые и бинарные ресурсы: rootBundle и чтение файлов](#тема-4-текстовые-и-бинарные-ресурсы-rootbundle-и-чтение-файлов)
6. [Тема 5. Типобезопасность ассетов (FlutterGen) и предзагрузка (Precaching)](#тема-5-типобезопасность-ассетов-fluttergen-и-предзагрузка-precaching)
7. [50 Смешанных заданий по работе с ресурсами (Asset Mastery)](#50-смешанных-заданий-по-работе-с-ресурсами)

---
## 50 Смешанных заданий по работе с ресурсами

Задания разделены по реальным направлениям коммерческой мобильной разработки (E-Commerce, FinTech, Media, Games, Onboarding).

### Блок 1: Растровая графика, экраны и адаптивность (1–10)

1. **Адаптивный баннер акции:** Сверстайте рекламный баннер, корректно отображающий графику на экранах от `1.0x` (старые телефоны) до `3.0x` (флагманы).
<img width="1917" height="536" alt="image" src="https://github.com/user-attachments/assets/364b0fc2-38f1-46dc-a0a1-f5020ead2011" />
<img width="305" height="876" alt="image" src="https://github.com/user-attachments/assets/a5b0f615-34d9-4481-90ae-db2c4a296c67" />

2. **Ограничение декодирования памяти:** Загрузите 10 тяжелых фотографий галереи в сетку `GridView`, жестко ограничив размер декодирования параметром `cacheHeight: 150`.
<img width="1919" height="433" alt="image" src="https://github.com/user-attachments/assets/9e867c84-3f05-4af9-8a7e-79b413c514af" />
<img width="1193" height="915" alt="image" src="https://github.com/user-attachments/assets/778d214c-ba58-4028-91d4-7bbc4b727be5" />

3. **Плейсхолдер с размытием (BlurHash):** Реализуйте показ компактного размытого плейсхолдера во время декодирования полноразмерного ассета.
<img width="1918" height="77" alt="image" src="https://github.com/user-attachments/assets/f740971f-9375-434f-b1e7-aaba6c6cf23a" />

4. **Круглый аватар с границей:** Оформите изображение пользователя внутри `Container` с рамкой цвета темы и скруглением `BoxShape.circle`.
<img width="1918" height="192" alt="image" src="https://github.com/user-attachments/assets/99831c2e-1e0e-4a22-8cb8-2608e3794aee" />
<img width="1918" height="187" alt="image" src="https://github.com/user-attachments/assets/b0054831-83d9-4842-840f-a5e89882738a" />

5. **Фоновый паттерн с повторением (Repeat):** Настройте бесшовное замощение фона экрана миниатюрным ассетом с помощью `ImageRepeat.repeat`.
<img width="1918" height="136" alt="image" src="https://github.com/user-attachments/assets/9f91b8b1-d8df-45f8-9f71-9009c94def14" />

6. **Конвертация изображений в WebP:** Переведите 5 растровых PNG-файлов в формат WebP сжатия без потерь и сравните уменьшение размера APK-бандла.
<img width="724" height="332" alt="image" src="https://github.com/user-attachments/assets/f4e5d8fb-add6-406b-b91e-f11945071afd" />

7. **Инверсия цветов темной темы:** Реализуйте смену логотипа компании на контрастную версию при переключении `ThemeMode.dark`.
<img width="1919" height="318" alt="image" src="https://github.com/user-attachments/assets/4fee5df4-2db5-44a5-8648-ed0e7fabe6f1" />
<img width="1919" height="315" alt="image" src="https://github.com/user-attachments/assets/ddcbc05a-829c-4aea-b65f-1b9faa097db7" />

8. **Эффект параллакса на ассете:** Сделайте смещение фонового изображения при прокрутке экрана `CustomScrollView`.
<img width="1919" height="502" alt="image" src="https://github.com/user-attachments/assets/1dede0be-b518-4c1f-aa11-80852e9f16fb" />
<img width="1918" height="314" alt="image" src="https://github.com/user-attachments/assets/271c4b3a-31eb-4d83-9108-8665b547d65c" />

9. **Виджет сравнения "До/После":** Сверстайте интерактивный ползунок, открывающий две наложенные картинки из ассетов.
<img width="1918" height="786" alt="image" src="https://github.com/user-attachments/assets/38ad255c-41b5-422a-a6f3-4cc61afe0832" />

10. **Кэш-менеджер для ассетов:** Разработайте синглтон-сервис, проводящий пакетный `precacheImage` для 10 ключевых экранов при запуске приложения.
<img width="727" height="258" alt="image" src="https://github.com/user-attachments/assets/dedd86cb-bde6-4729-b327-c603f45b2d4f" />
<img width="1189" height="911" alt="image" src="https://github.com/user-attachments/assets/8f906ac2-5517-4ca9-91ce-5c27d700067c" />

### Блок 2: Векторная графика (SVG) и Lottie (11–20)

11. **Интерактивная карта торгового зала (SVG):** Выведите SVG-схему этажа магазина с возможностью клика по отдельным отделам.
<img width="1917" height="384" alt="image" src="https://github.com/user-attachments/assets/866772cb-6b03-47a9-bd6e-adf3f8d1bf01" />

12. **Анимированный статус доставки (Lottie):** Сделайте переключение Lottie-анимаций в зависимости от статуса заказа: «Готовится», «Курьер в пути», «Доставлен».
<img width="1919" height="279" alt="image" src="https://github.com/user-attachments/assets/347b14d9-db62-4f37-beab-f867d7d55519" />

13. **Таббар с анимированными иконками:** Сверстайте нижнюю панель навигации `BottomNavigationBar`, где иконки проигрывают короткую векторную микро-анимацию при выборе.
<img width="1919" height="185" alt="image" src="https://github.com/user-attachments/assets/e5bf34f2-4bfd-4335-ae12-dc4802e62826" />

14. **Эффект конфетти при победе:** Запустите полноэкранную Lottie-анимацию салюта поверх экрана поздравления пользователя.
<img width="1918" height="802" alt="image" src="https://github.com/user-attachments/assets/de649b3b-d928-4f22-a11f-acbac479f315" />

15. **Динамическая замена цвета в Lottie:** Измените цвет шарфа персонажа в Lottie-анимации через класс `ValueDelegate`.
<img width="1916" height="273" alt="image" src="https://github.com/user-attachments/assets/c077b0df-11d3-4b50-9a9c-73a282cd6b3e" />
<img width="1913" height="281" alt="image" src="https://github.com/user-attachments/assets/2a8cf85c-ce5f-498c-8f1f-8706ead5e446" />

16. **SVG-график аналитики:** Отобразите векторную инфографику с динамической подстановкой акцентного цвета бренда.
<img width="1915" height="298" alt="image" src="https://github.com/user-attachments/assets/b09e37f5-2367-4c13-89f0-46d02e5368ca" />
<img width="1917" height="309" alt="image" src="https://github.com/user-attachments/assets/7652e476-6fc2-4633-a488-a2d2dd3be735" />

17. **Анимация перелистывания страниц (Onboarding):** Привяжите анимацию Lottie к горизонтальному свайпу контроллера `PageView`.
<img width="1915" height="312" alt="image" src="https://github.com/user-attachments/assets/c6300867-f7e0-4ea1-94c2-d295ee3c431f" />
<img width="1909" height="306" alt="image" src="https://github.com/user-attachments/assets/ed4fdd4a-5b38-495e-8bf7-d20fa489ea38" />

18. **SVG-бейджи наград:** Сверстайте сетку из 6 бейджей достижений, заблокированные награды отображайте полупрозрачным монохромным фильтром.
<img width="1918" height="213" alt="image" src="https://github.com/user-attachments/assets/abdb20be-bdb1-4196-b5aa-515232dacfb3" />

19. **Кнопка с индикатором загрузки внутри:** Сделайте кнопку подтверждения, в которой текст при клике сменяется маленькой Lottie-анимацией спиннера.
<img width="1913" height="162" alt="image" src="https://github.com/user-attachments/assets/b4fcac7f-07b8-4071-afa9-14ea67402d2d" />

20. **Аудит производительности SVG:** Протестируйте частоту кадров (FPS) при рендеринге 100 сложных SVG-иконок в длинном списке `ListView`.
<img width="1902" height="405" alt="image" src="https://github.com/user-attachments/assets/62234fb3-20fd-435a-a8ac-68b0e84c9f2e" />


### Блок 3: Шрифты, глифы и типографика (21–30)

21. **Динамический размер шрифта для слабовидящих:** Настройте текстовые стили так, чтобы они масштабировались системным коэффициентом `MediaQuery.textScalerOf(context)`.
<img width="1918" height="199" alt="image" src="https://github.com/user-attachments/assets/0bf2c0bb-398a-45df-b8fe-516e195f5fde" />

22. **Моноширинный таймер обратного отсчета:** Выведите таймер «00:59:01» шрифтом с табличными цифрами, исключив горизонтальное дрожание текста при смене секунд.
<img width="1915" height="161" alt="image" src="https://github.com/user-attachments/assets/e170efb5-6b55-4cdf-b7f1-a024ddda9527" />

23. **Стилизованная буквица (Drop Cap):** Оформите первую букву статьи гигантским акцентным шрифтом с обтеканием остальным текстом.
<img width="1918" height="175" alt="image" src="https://github.com/user-attachments/assets/ab7185a7-f1cc-4398-9c16-1f2bf088c9bb" />

24. **Собственный пак иконок компании:** Упакуйте 10 корпоративных символов в файл шрифта `.ttf` и напишите статический класс иконок `AppIcons.wallet`.
<img width="1914" height="123" alt="image" src="https://github.com/user-attachments/assets/118dfa09-1e54-4725-8a32-1c2e0c0ea00f" />

25. **Двуязычный шрифтовой набор:** Настройте семейство шрифтов с автоматическим откатом (Fallback) на китайские и арабские иероглифы.
<img width="1918" height="115" alt="image" src="https://github.com/user-attachments/assets/20e50366-c091-4d83-9fd6-224778259413" />

26. **Кастомный градиент на тексте:** Реализуйте градиентную заливку заголовка с использованием шейдера `ShaderMask` поверх кастомного шрифта.
<img width="1916" height="153" alt="image" src="https://github.com/user-attachments/assets/19a3eba4-e9bb-4ea6-bb02-031fdf7a4d33" />

27. **Шрифтовой трекинг и кернинг:** Сверстайте заголовок премиум-карты с увеличенным межбуквенным интервалом `letterSpacing: 4.0`.
<img width="1916" height="176" alt="image" src="https://github.com/user-attachments/assets/f8dc7c66-7de4-4e9c-a8a2-c7b3b311d04e" />

28. **Пакетное подключение локалей шрифтов:** Сконфигурируйте раздельные шрифты для русского (кириллица) и греческого алфавитов.
<img width="1916" height="129" alt="image" src="https://github.com/user-attachments/assets/faf3b6f3-d123-41cf-8c22-9755ab22e864" />

29. **Офлайн-упаковка Google Fonts:** Скачайте шрифт из репозитория Google и переведите его на локальное обслуживание без сетевых запросов.
<img width="1912" height="163" alt="image" src="https://github.com/user-attachments/assets/3e0004a5-5229-45ba-b96f-e1c2f8404e27" />

30. **Интерактивный селектор шрифтов:** Сделайте экран настроек чтения в читалке книг с выбором из 4 предустановленных гарнитур (Serif, Sans, Mono, Rounded).
<img width="1914" height="203" alt="image" src="https://github.com/user-attachments/assets/04209e8d-3a7a-4926-89c3-835a143b2fb4" />
<img width="1911" height="143" alt="image" src="https://github.com/user-attachments/assets/89923496-3886-4958-a1a3-7e7ddca4e0dd" />
<img width="1915" height="197" alt="image" src="https://github.com/user-attachments/assets/c63e3075-9846-484c-9dc1-ae1f2da2c590" />

### Блок 4: Чтение JSON, файлов конфигурации и баз (31–40)

31. **Локальный каталог стран с телефонными кодами:** Загрузите JSON со 190 странами, флагами и кодами телефонов для экрана регистрации.
<img width="1918" height="433" alt="image" src="https://github.com/user-attachments/assets/4a376703-b9d5-42fb-8c17-ef10af02aee2" />

32. **Предзагруженная база городов России:** Распарсите локальный CSV-файл с 1100 городами и реализуйте быстрый поиск по первым буквам.
<img width="1907" height="233" alt="image" src="https://github.com/user-attachments/assets/1778bbd6-884f-4843-a2f3-8a081f744312" />

33. **Конфигурационный файл темы оформления:** Считайте палитру оформления интерфейса из внешнего файла `theme_config.json`.
<img width="1914" height="201" alt="image" src="https://github.com/user-attachments/assets/ca3d0734-d6b6-42c3-8dd6-fd25f38aafd5" />

34. **Экран "Часто задаваемые вопросы" (FAQ):** Сформируйте раскрывающийся список `ExpansionTile` на основе локального JSON-файла вопросов и ответов.
<img width="1917" height="414" alt="image" src="https://github.com/user-attachments/assets/ec5bd671-5cc8-42b7-85a9-ad32694d9f2f" />

35. **Локальный справочник правил дорожного движения:** Реализуйте загрузку билетов ПДД с картинками и текстами вопросов из ассетов.
<img width="1910" height="407" alt="image" src="https://github.com/user-attachments/assets/25f3dfe6-b029-4e0a-9f87-d2889bb9464c" />

36. **Чтение файла Markdown:** Загрузите файл документации `changelog.md` из ассетов и отрендерите его через пакет `flutter_markdown`.
<img width="1915" height="252" alt="image" src="https://github.com/user-attachments/assets/bffd317a-38de-4edc-b4b8-eb38a94b48c3" />

37. **Инициализация шифрованного хранилища дефолтными ключами:** Считайте сертификат открытого ключа из файла `assets/certs/public.pem`.
<img width="1908" height="177" alt="image" src="https://github.com/user-attachments/assets/eb82d25f-2856-4be6-831a-722d6f6a645e" />

38. **Валидация целостности JSON при сборке:** Напишите Unit-тест, проверяющий корректность структуры и синтаксиса всех JSON-файлов в папке `assets/`.
<img width="1916" height="136" alt="image" src="https://github.com/user-attachments/assets/2da7abb7-cdb1-4a18-b241-098fb7d60fb8" />

39. **Эмулятор задержки локального API:** Создайте фейковый сервис, возвращающий данные из JSON-файлов с искусственной паузой `Future.delayed(500ms)`.
<img width="1915" height="222" alt="image" src="https://github.com/user-attachments/assets/8e59bb49-302b-4264-b754-f1701edf477e" />

40. **Пакетная распаковка ZIP-архива ассетов:** Распакуйте архив со звуками птиц во внутреннее хранилище смартфона при первом запуске игры.
<img width="1906" height="176" alt="image" src="https://github.com/user-attachments/assets/c03da8c8-bb61-42ac-a1d6-76eb8a256dca" />

### Блок 5: Оптимизация памяти, предзагрузка и кодогенерация (41–50)

41. **Полная интеграция FlutterGen:** Переведите коммерческий проект со 100 строковыми путями на типобезопасные классы `Assets.images...`.
<img width="1918" height="306" alt="image" src="https://github.com/user-attachments/assets/877ad41b-f7b7-42ec-beb4-997ec36b0c27" />

42. **Профилирование памяти утечек растра:** С помощью DevTools Memory профилировщика зафиксируйте объем, занимаемый декодированными изображениями.
<img width="1913" height="411" alt="image" src="https://github.com/user-attachments/assets/69820b37-a092-4d5e-9a64-80c0114b83b1" />

43. **Очистка системного кэша картинок:** Реализуйте сброс кэша `imageCache.clear()` и `imageCache.clearLiveImages()` при нехватке памяти.
<img width="1916" height="148" alt="image" src="https://github.com/user-attachments/assets/0065a9d3-dc94-479c-bc3e-b2ed7bb7344f" />

44. **Прогрессивный сплэш-скрин с предзагрузкой:** Запустите параллельный прогрев 15 ассетов во время показа стартового сплэш-экрана.
<img width="1915" height="160" alt="image" src="https://github.com/user-attachments/assets/0b3f61c9-f426-44e5-9e14-e83495903c32" />

45. **Изоляция ассетов в модуле UI Kit:** Создайте независимый пакет `shared_ui`, упакуйте туда все шрифты и логотипы, и подключите его в основное приложение через параметр `package`.
<img width="1915" height="196" alt="image" src="https://github.com/user-attachments/assets/6088f30a-2bfc-473b-a623-6034fa4f6ae3" />

46. **Контроль размера ассетов в CI:** Напишите скрипт проверки, блокирующий коммит картинок весом более 500 КБ без предварительной оптимизации.
<img width="1912" height="236" alt="image" src="https://github.com/user-attachments/assets/14ee8517-42f6-42e4-8cb4-4d5cde861902" />

47. **Адаптивный ресайз картинок под экран:** Настройте параметры `cacheWidth` пропорционально ширине экрана устройства через `MediaQuery.sizeOf(context)`.
<img width="1914" height="819" alt="image" src="https://github.com/user-attachments/assets/8bbeaf10-065a-411d-a57a-d9091ec094f6" />

48. **Политика кэширования для слабых устройств:** Проверяйте объем RAM смартфона и отключайте анимации Lottie на устройствах с памятью менее 3 ГБ.
<img width="1913" height="245" alt="image" src="https://github.com/user-attachments/assets/5578267f-8c99-4dec-b18d-87c126e3e039" />
<img width="1910" height="238" alt="image" src="https://github.com/user-attachments/assets/f5e48c3b-1be1-4826-bba7-3ab543dd371d" />

49. **Пакетная конвертация векторных иконок в код:** Преобразуйте 20 SVG-иконок в чистые классы рисования через `CustomPainter` для мгновенного рендеринга.
<img width="1910" height="144" alt="image" src="https://github.com/user-attachments/assets/7c61932b-c40e-4142-bd88-d9d24c8995c9" />

50. **Итоговый аудит ресурсного контура приложения (Production Audit):**
<img width="1914" height="317" alt="image" src="https://github.com/user-attachments/assets/e8da262a-6a90-48bf-bda7-5085b7594078" />
<img width="1919" height="328" alt="image" src="https://github.com/user-attachments/assets/12369709-2a7d-4b8f-b670-ec5917cf17a2" />

    - Проверьте отсутствие дублирующихся файлов в папке `assets/`.
    - Подтвердите наличие разрешений `1.0x`, `2.0x`, `3.0x` для всей ключевой растровой графики.
    - Убедитесь в отсутствии белых миганий при переходах между первыми тремя экранами.
    - Проверьте полную работоспособность приложения в режиме «В самолете» (Airplane Mode).

---
