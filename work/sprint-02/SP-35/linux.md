s2-01, вариант 3.5 (servicepro, сервисный участок №5, sp-35)

ресурс: /opt/pm01-s2/status.txt (unit=SP-35), каталог root:s2readers 750, файл root:s2readers 640.

матрица прав:

| субъект | этап | чтение | запись | факт |
|---|---|---|---|---|
| s2operator | до acl | да | нет | unit=SP-35 / permission denied |
| s2guest | до acl | нет | нет | permission denied |
| s2operator | после выдачи acl | да | нет | unit=SP-35 / permission denied |
| s2guest | после выдачи acl | да | нет | unit=SP-35 / permission denied |
| s2operator | после отзыва acl | да | нет | unit=SP-35 / permission denied |
| s2guest | после отзыва acl | нет | нет | permission denied |

выдача acl гостю: setfacl -m u:s2guest:x на каталог и u:s2guest:r на файл.
отзыв: setfacl -x u:s2guest с каталога и файла, временные записи удалены.
