1. вариант и состояние стенда

вариант 3.5, servicepro, сервисный участок №5, sp-35.
проверила контейнеры: app и nginx работают, db в статусе healthy. nginx слушает только 127.0.0.1:8080, порт приватный, наружу не открыт.
память: всего 7.8gi, свободно 5.0gi.
диск /workspaces: занято 15%, свободно 26g.
через ss -lnt убедилась, что порт 8080 слушается локально.

2. http-проверки и опыт с базой

запросы отправила в графическом клиенте bruno через приватный проброс порта на 18080.
get /api/health вернул 200 ok и json: status=ok, database=connected, service=pm01-tickets. в заголовках есть cache-control: no-store.
get /api/s3-check-SP-35 вернул 404 not found и json с сообщением, что маршрут не найден. такой 404 на специально неверном пути это ожидаемый результат проверки, а не признак атаки.

затем посмотрела код app/server.mjs и разобралась, что проверяет health. маршрут /api/health выполняет pool.query('SELECT 1'), то есть проверяет доступность соединения с postgresql. маршрут /api/tickets читает реальные данные запросом SELECT * FROM tickets WHERE company=$1 AND variant=$2 ORDER BY id DESC LIMIT 50.

провела опыт при трёх состояниях базы:

| состояние бд | /api/health | /api/tickets |
|---|---|---|
| база доступна | 200 ok, database=connected | 200 ok, count=5 (sp-35) |
| база остановлена (docker compose stop db, db exited 0) | 500 internal server error, "ошибка сервера" | 500 internal server error, "ошибка сервера" |
| база восстановлена (docker compose up -d db, db up healthy) | 200 ok, database=connected | 200 ok, count=5 (sp-35) |

после опыта вернула базу в работу, она стала healthy, оба запроса снова отвечают 200. значит health не даёт ложного статуса connected при упавшей базе.

3. журнал nginx

через фильтр docker compose logs --since 15m nginx 2>&1 | grep -F "/api/s3-check-SP-35" нашла оба своих запроса:
172.18.0.1 - - [25/Dec/2026:07:55:14 +0000] "GET /api/s3-check-SP-35 HTTP/1.1" 404 84 "-" "curl/8.5.0" "-"
172.18.0.1 - - [25/Dec/2026:07:54:03 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
символ | передаёт вывод журнала в grep, а grep -F ищет точное вхождение строки как обычный текст, без спецсимволов.

4. разбор pcap в wireshark

открыла sprint-03/examples/wireshark/http-demo.pcapng, применила фильтр http.
в пакете 4 (время 0.300000) увидела запрос от клиента 192.0.2.10 (порт 51000) к серверу 192.0.2.20 (порт 80): GET /demo HTTP/1.1, host: 192.0.2.20.
в пакете 6 (время 0.500000) пришёл ответ сервера 192.0.2.20 клиенту 192.0.2.10: HTTP/1.1 200 OK (text/plain).
через Follow TCP Stream увидела тот же обмен в одном tcp-потоке.
