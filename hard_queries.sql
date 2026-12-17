-- Упражнение 1

-- Составьте отчетную таблицу об успеваемости студентов по каждому из предметов.

select
    s.lastname,
    s.firstname,
    sub.name,
    count(*) as marks_count,
    round(avg(m.mark), 2) as avg_mark,
    min(m.mark) as min_mark,
    max(m.mark) as max_mark
from student_marks m
join students s on s.id = m.student_id
join subjects sub on sub.id = m.subject_id
group by s.id, sub.id
order by s.lastname, s.firstname, sub.name;

-- Вычислите средний балл по каждому предмету для каждого студента.

select
    s.lastname,
    s.firstname,
    sub.name,
    round(avg(m.mark), 2) as avg_mark
from student_marks m
join students s on s.id = m.student_id
join subjects sub on sub.id = m.subject_id
group by s.id, sub.id
order by s.lastname, s.firstname, sub.name;

-- Составьте по каждому студенту отчет о количестве тех или иных оценок:
-- Иванов, 5 - 11 штук, Иванов, 4 - 7 штук и т.п.

select
    s.lastname,
    s.firstname,
    m.mark,
    count(*) as cnt
from student_marks m
join students s on s.id = m.student_id
group by s.id, m.mark
order by s.lastname, s.firstname, m.mark desc;

-- Найдите самого успевающего и самого неуспевающего студента.

select
    s.lastname,
    s.firstname,
    round(avg(m.mark), 2) as avg_mark
from student_marks m
join students s on s.id = m.student_id
group by s.id
order by avg_mark desc
limit 1;

select
    s.lastname,
    s.firstname,
    round(avg(m.mark), 2) as avg_mark
from student_marks m
join students s on s.id = m.student_id
group by s.id
order by avg_mark
limit 1;

-- Найдите дисциплину, которая суммарно дается легче всего всем студентам.

select
    sub.name,
    round(avg(m.mark), 2) as avg_mark
from student_marks m
join subjects sub on sub.id = m.subject_id
group by sub.id
order by avg_mark desc
limit 1;

-- Выведите расписание предметов на каждый день.

select
    sch.date,
    group_concat(sub.name order by sub.name separator ', ') as subjects
from subject_schedules sch
join subjects sub on sub.id = sch.subject_id
group by sch.date
order by sch.date;


-- Упражнение 2

-- Создайте таблицу student_presents с данными о посещаемости.

drop table if exists student_presents;

create table student_presents (
    id int unsigned not null auto_increment,
    student_id int unsigned not null,
    subject_id int unsigned not null,
    date date not null,
    present tinyint(1) unsigned not null default 1,
    primary key (id),
    unique key student_subject_date (student_id, subject_id, date)
);

-- Заполните таблицу некоторыми произвольными значениями по каждому студенту
-- на каждый прошедший день (не меньше 2 недель).

insert into student_presents (student_id, subject_id, date, present)
select
    st.id,
    sch.subject_id,
    sch.date,
    if((st.id * 31 + sch.subject_id * 17 + dayofyear(sch.date) * 7) % 100 < 80, 1, 0)
from students st
cross join subject_schedules sch
join (
    select distinct date
    from subject_schedules
    order by date desc
    limit 14
) last_days on last_days.date = sch.date;

-- Создайте отчет о посещаемости студентов по тем или иным дисциплинам.

select
    sub.name,
    count(*) as total,
    sum(p.present) as visited,
    count(*) - sum(p.present) as missed,
    round(100 * sum(p.present) / count(*), 2) as attendance
from student_presents p
join subjects sub on sub.id = p.subject_id
group by sub.id
order by attendance desc;

select
    s.lastname,
    s.firstname,
    sub.name,
    count(*) as total,
    sum(p.present) as visited,
    count(*) - sum(p.present) as missed,
    round(100 * sum(p.present) / count(*), 2) as attendance
from student_presents p
join students s on s.id = p.student_id
join subjects sub on sub.id = p.subject_id
group by s.id, sub.id
order by s.lastname, s.firstname, sub.name;
