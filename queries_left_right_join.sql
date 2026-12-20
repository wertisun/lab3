-- ============================================================
-- Лабораторная работа №3. Межтабличные связи (PostgreSQL)
-- Вариант 32. Сцепки трамваев и их составы
-- ------------------------------------------------------------
-- Файл содержит оба обязательных запроса:
--   1) LEFT JOIN  — все сцепки и их составы;
--   2) RIGHT JOIN — все составы и их сцепки.
--
-- База данных: tram_depot
-- ============================================================

-- ============================================================
-- 1. LEFT JOIN
-- Условие варианта: если в сцепку не добавлено трамваев,
-- оставить пустое поле.
--
-- Левая таблица scepki сохраняется целиком. Для сцепок без
-- состава (7, 8, 12) поля состава будут NULL.
-- ============================================================

SELECT
    s.nomer_scepki,
    s.kolichestvo_vagonov,
    s.dlina_scepki,
    s.data_sostavleniya_scepki,
    s.vozmozhnost_reversivnogo_dvizheniya,
    ss.nomer_scepki         AS nomer_scepki_v_sostave,
    ss.nomer_tramvaya,
    ss.vedushiy_tramvay,
    ss.nomer_vagona_v_scepki
FROM scepki AS s
LEFT JOIN sostavy_scepok AS ss
    ON ss.nomer_scepki = s.nomer_scepki
ORDER BY
    (ss.nomer_scepki IS NULL) DESC,   -- сначала сцепки без состава
    s.nomer_scepki,
    ss.nomer_vagona_v_scepki;

-- ============================================================
-- 2. RIGHT JOIN
-- Условие варианта: если определён состав для незарегистрированной
-- сцепки, оставить пустое поле.
--
-- Правая таблица sostavy_scepok сохраняется целиком. Для
-- "сиротских" строк с несуществующей сцепкой 9999 все поля
-- сцепки будут NULL.
-- ============================================================

SELECT
    s.nomer_scepki,
    s.kolichestvo_vagonov,
    s.dlina_scepki,
    s.data_sostavleniya_scepki,
    s.vozmozhnost_reversivnogo_dvizheniya,
    ss.nomer_scepki         AS nomer_scepki_v_sostave,
    ss.nomer_tramvaya,
    ss.vedushiy_tramvay,
    ss.nomer_vagona_v_scepki
FROM scepki AS s
RIGHT JOIN sostavy_scepok AS ss
    ON ss.nomer_scepki = s.nomer_scepki
ORDER BY
    (s.nomer_scepki IS NULL) DESC,    -- сначала строки без сцепки
    ss.nomer_scepki,
    ss.nomer_vagona_v_scepki;
