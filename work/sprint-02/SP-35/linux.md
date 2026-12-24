| субъект | операция | до acl | после выдачи acl | после отзыва acl |
|---|---|---|---|---|
| s2operator | чтение | разрешено (unit=sp-35) | разрешено (unit=sp-35) | разрешено (unit=sp-35) |
| s2operator | запись | запрещено (permission denied) | запрещено (permission denied) | запрещено (permission denied) |
| s2guest | чтение | запрещено (permission denied) | разрешено (unit=sp-35) | запрещено (permission denied) |
| s2guest | запись | запрещено | запрещено | запрещено |
