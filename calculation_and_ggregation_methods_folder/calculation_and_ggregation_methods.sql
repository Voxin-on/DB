-- Упражнение 1

-- По таблице clients из прошлого задания подсчитайте: а) общее количество записей (клиентов), 
-- б) количество клиентов старше 1990 года, 
-- в) количество клиентов с именем Thomas, Barbara, Willie (по каждому из имен);
select count(*) from clients;

select count(*) from clients 
where dbirth < '1990-01-01';

select name, count(*) from clients 
where name in ('Thomas','Barbara','Willie')
group by name;

-- Подсчитайте сколько клиентов а) по каждому году рождения, б) по году рождения среди мужчин и женщин;
select year(dbirth), count(*) from clients
group by year(dbirth)
order by year(dbirth);

select year(dbirth), gender, count(*) from clients
group by year(dbirth), gender
order by year(dbirth), gender;

-- Подсчитайте количество клиентов рожденных по разным месяцам (например, в январе - 15, 
-- в феврале - 4, и т.д.);
select month(dbirth), count(*) from clients
group by month(dbirth)
order by month(dbirth);

-- Определите: а) средний возраст по всем клиентам, б) минимальный возраст, в) максимальный возраст;
select avg(timestampdiff(year, dbirth, curdate())) as avg_age
from clients;

select min(timestampdiff(year, dbirth, curdate())) as min_age
from clients;

select max(timestampdiff(year, dbirth, curdate())) as max_age
from clients;

-- Перечислите уникальные имена клиентов, рожденных в соответствующие периоды: 
-- 1960-1969, 1970-1979, 1980-1989, 1990-1999;
with distinct_names as (
    select distinct
        case 
            when dbirth >= '1960-01-01' and dbirth < '1970-01-01' then '1960-1969'
            when dbirth >= '1970-01-01' and dbirth < '1980-01-01' then '1970-1979'
            when dbirth >= '1980-01-01' and dbirth < '1990-01-01' then '1980-1989'
            when dbirth >= '1990-01-01' and dbirth < '2000-01-01' then '1990-1999'
        end as period,
        name
    from clients
    where dbirth >= '1960-01-01' and dbirth < '2000-01-01'
)
select 
    period,
    json_arrayagg(name) as names_json
from distinct_names
group by period
order by period;

-- Перечислите количество женщин и мужчин, рожденных в соответствующие периоды: 1940-1949, 1950-1959, 
-- 1960-1969, 1970-1979.
select
    case 
        when dbirth >= '1940-01-01' and dbirth < '1950-01-01' then '1940-1949'
        when dbirth >= '1950-01-01' and dbirth < '1960-01-01' then '1950-1959'
        when dbirth >= '1960-01-01' and dbirth < '1970-01-01' then '1960-1969'
        when dbirth >= '1970-01-01' and dbirth < '1980-01-01' then '1970-1979'
    end as period,
    gender,
    count(*)
from clients
where dbirth >= '1940-01-01' and dbirth < '1980-01-01'
group by period, gender
order by period, gender;

-- Упражнение 2

-- Импортируйте дамп БД stats.sql, в нем некая таблица со статистикой;
-- Сделайте подсчет суммы хитов и загрузок: а) по каждому дню, б) по каждой стране, 
-- в) по каждому дню по каждой стране;
select date, sum(hits), sum(loads)
from stats
group by date
order by date;

select country, sum(hits), sum(loads)
from stats
group by country
order by country;

select date, country, sum(hits), sum(loads)
from stats
group by date, country
order by date, country;

-- Вычислите среднее значение хитов: а) по дням, б) по странам
select date, avg(hits)
from stats
group by date
order by date;

select country, avg(hits)
from stats
group by country
order by country;

-- Вычислите среднее значение загрузок: а) по дням, б) по странам;
select date, avg(loads)
from stats
group by date
order by date;

select country, avg(loads)
from stats
group by country
order by country;

-- Определите максимальное и минимальное значение загрузок: а) по дням, б) по странам;
select date, max(loads), min(loads)
from stats
group by date
order by date;

select country, max(loads), min(loads)
from stats
group by country
order by country;


-- Вычислите по каждому дню конверсию (отношение хитов к загрузкам);
select date, sum(hits)/nullif(sum(loads), 0) as conversion
from stats
group by date
order by date;

-- Найдите день с максимальной конверсией;
select date, sum(hits)/nullif(sum(loads), 0) as conversion
from stats
group by date
order by conversion desc
limit 1;

--     Найдите топ-5 стран с максимальной конверсией;
select country, sum(hits)/nullif(sum(loads), 0) as conversion
from stats
group by country
order by conversion desc
limit 5;
