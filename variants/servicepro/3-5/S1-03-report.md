# S1-03 — вариант 3.5 SP-35

компания: ServicePro, подразделение: Сервисный участок №5.

выполнила:
1. Выбрала вариант 3.5 через select_variant.py.
2. запустила контейнеры через docker compose up -d --build.
3. проверила /api/health — HTTP 200, database connected.
4. загрузила данные через import_seed.sh.
5. создала заявку через POST /api/tickets с unit_code SP-35, получил id=4.
6. проверила её через GET /api/tickets и SQL SELECT в базе.

Проверка:
- docker compose ps: nginx, app, db запущены, db healthy.
- Порт 5432 у базы наружу не открыт.
- .env в Git не добавлен.
