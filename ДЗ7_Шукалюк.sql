USE hw4;

/* 
для таблиці orders з атрибута date витягує рік, місяць і число. 
Виведіть на екран їх у три окремі атрибути поряд з атрибутом id та оригінальним атрибутом date
*/

SELECT
id,
date,
YEAR(date) as year,
MONTH(date) as momth,
DAy(date) as day

FROM orders
;

/* 
для таблиці orders до атрибута date додає один день. 
На екран виведіть атрибут id, оригінальний атрибут date та результат додавання
*/

SELECT
id,
date,
DATE_ADD(date, INTERVAL 1 DAY) AS new_date

FROM orders
;

/* 
для таблиці orders для атрибута date відображає кількість секунд з початку відліку (показує його значення timestamp).
*/

SELECT
id,
date,
UNIX_TIMESTAMP(date) AS timestamp

FROM orders
;

/* 
скільки таблиця orders містить рядків з атрибутом date 
у межах між 1996-07-10 00:00:00 та 1996-10-08 00:00:00.
*/

SELECT *

FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00'
;

/* 
 orders виводить на екран атрибут id, атрибут date та JSON-об’єкт 
 {"id": <атрибут id рядка>, "date": <атрибут date рядка>}. 
*/

SELECT
id,
date,
JSON_OBJECT(id, date) AS extracted_value
FROM orders
;