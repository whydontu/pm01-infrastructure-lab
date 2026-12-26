s3-02, вариант 3.5 (servicepro, sp-35)

версия и среда: ubuntu 24.04.5 lts (noble), пакет хоста. до обновления curl 8.5.0-2ubuntu10.16.

cve: cve-2026-8926 (ubuntu security, https://ubuntu.com/security/CVE-2026-8926). суть: при .netrc и url с логином без пароля curl мог взять пароль другого пользователя хоста. приоритет ubuntu low, cvss 3: 9.1 critical. уязвима 8.5.0-2ubuntu10.16, исправлена в 8.5.0-2ubuntu10.17. не эксплуатировала.

обновление: после sudo apt update проверила через apt-get -s install --only-upgrade curl (4 пакета, без удалений), затем установила обновление. curl стал 8.5.0-2ubuntu10.17. образы контейнеров не менялись.

работоспособность: до и после docker compose ps без изменений (db healthy, app и nginx up), /api/health -> 200 ok, database=connected.

эталон: sha256sum nginx/default.conf compose.yaml app/server.mjs > work/sprint-03/SP-35/checksums.sha256. проверка sha256sum -c дала ok для всех трёх файлов.

опыт integrity: trusted.sha256 считаю независимым исходным эталоном, second.sha256 относится к изменённой версии.
- original.txt как demo.txt по trusted.sha256: ok.
- diff -u original.txt changed.txt: изменено limit=20 на limit=30.
- changed.txt как demo.txt: по trusted.sha256 failed, по second.sha256 ok.
доверие: совпадение с second.sha256 не доказывает целостность, так как он не независимый эталон; проверка идёт по trusted.sha256. рабочие файлы не менялись.
