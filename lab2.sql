--Выбрать всез читателей, у которых фамилия, имя и отчество начинаются на одну букву--
SELECT *
FROM readers
WHERE LEFT(LOWER(last_name), 1) = LEFT(LOWER(first_name), 1)
AND LEFT(LOWER(first_name), 1) = LEFT(LOWER(middle_name), 1);

--Выбрать всех читателей, которым за утерянные книги был назначен штраф более 100 рублей--
SELECT DISTINCT r.*
FROM readers r
JOIN fines f ON r.reader_id = f.reader_id
WHERE f.lost_book = TRUE
AND f.fine_amount > 100;

--Создать таблицу, содержащую данные 1 запроса с указанием адресов и контактных телефонов--
CREATE TABLE readers_variant4 AS
SELECT reader_id, last_name, first_name, middle_name, address, phone
FROM readers
WHERE LEFT(LOWER(last_name), 1) = LEFT(LOWER(first_name), 1)
AND LEFT(LOWER(first_name), 1) = LEFT(LOWER(middle_name), 1);

--Добавить в созданную таблицу читателейБ возраст которых меньше 18 лет--
INSERT INTO readers_variant4
SELECT reader_id, last_name, first_name, middle_name, address, phone
FROM readers r
WHERE birth_date > CURRENT_DATE
INTERVAL '18 years'
AND NOT EXISTS (
SELECT 1 FROM readers_variant4 v
WHERE v.reader_id = r.reader_id
);

--В созданной таблице для телефонных номеров с кодом 495 изменить код на 499--
UPDATE readers_variant4
SET phone = REPLACE(phone, '495', '499')
WHERE phone LIKE '%495%';

--Удалить из созданной таблицы всех читателей, у которых в номере телефона меньше 11 цифр--
DELETE FROM readers_variant4
WHERE phone IS NOT NULL
AND LENGTH(REGEXP_REPLACE(phone, '\D', '', 'g')) < 11;


--Посчитать сумму денег, выплаченных в качестве штрафов каждым читателем--
SELECT r.reader_id, r.last_name,
SUM(f.fine_amount) AS total_fines
FROM readers r
JOIN fines f ON r.reader_id = f.reader_id
GROUP BY r.reader_id, r.last_name;