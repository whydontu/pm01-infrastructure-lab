s2-02, вариант 3.5, servicepro, sp-35
схема: s2_sp, таблица: s2_sp.work_orders
роли: s2_reader, s2_editor (nologin, без суперправ)

права:
s2_reader: select +, insert -, update -, delete -
s2_editor: select +, insert +, update +, delete -

проверка через set role:
s2_reader: select вернул 2 строки sp-35; insert/update/delete -> permission denied
s2_editor: select 2 строки; insert id=99 sp-35 -> insert 0 1; update -> update 1; delete -> permission denied
тестовые изменения откатаны rollback, осталось 2 исходные строки

api: /api/health 200, /api/info 200
