```

mysql> -- По таблице clients из прошлого задания подсчитайте: а) общее количество записей (клиентов), 
Query OK, 0 rows affected (0,00 sec)

mysql> -- б) количество клиентов старше 1990 года, 
Query OK, 0 rows affected (0,00 sec)

mysql> -- в) количество клиентов с именем Thomas, Barbara, Willie (по каждому из имен);
Query OK, 0 rows affected (0,00 sec)

mysql> select count(*) from clients;
+----------+
| count(*) |
+----------+
|      384 |
+----------+
1 row in set (0,00 sec)

mysql> 
mysql> select count(*) from clients 
    -> where dbirth < '1990-01-01';
+----------+
| count(*) |
+----------+
|      338 |
+----------+
1 row in set (0,00 sec)

mysql> 
mysql> select name, count(*) from clients 
    -> where name in ('Thomas','Barbara','Willie')
    -> group by name;
+---------+----------+
| name    | count(*) |
+---------+----------+
| Barbara |        2 |
| Thomas  |        5 |
| Willie  |        1 |
+---------+----------+
3 rows in set (0,01 sec)

mysql> 

```



```

mysql> -- Подсчитайте сколько клиентов а) по каждому году рождения, б) по году рождения среди мужчин и женщин;
Query OK, 0 rows affected (0,00 sec)

mysql> select year(dbirth), count(*) from clients
    -> group by year(dbirth)
    -> order by year(dbirth);
+--------------+----------+
| year(dbirth) | count(*) |
+--------------+----------+
|         1930 |        6 |
|         1931 |        1 |
|         1932 |        6 |
|         1933 |        4 |
|         1934 |        4 |
|         1935 |        9 |
|         1936 |        6 |
|         1937 |        7 |
|         1938 |        3 |
|         1939 |        5 |
|         1940 |        4 |
|         1941 |        7 |
|         1942 |        5 |
|         1943 |        5 |
|         1944 |        3 |
|         1945 |        5 |
|         1947 |        6 |
|         1948 |        4 |
|         1949 |        7 |
|         1950 |        3 |
|         1951 |        8 |
|         1952 |        5 |
|         1953 |        4 |
|         1954 |        5 |
|         1955 |       10 |
|         1956 |        5 |
|         1957 |        6 |
|         1958 |        5 |
|         1959 |        4 |
|         1960 |        2 |
|         1961 |        7 |
|         1962 |        5 |
|         1963 |        6 |
|         1964 |        5 |
|         1965 |        9 |
|         1966 |        4 |
|         1967 |       12 |
|         1968 |       10 |
|         1969 |        4 |
|         1970 |        6 |
|         1971 |        5 |
|         1972 |       12 |
|         1973 |        9 |
|         1974 |        5 |
|         1975 |        7 |
|         1976 |        5 |
|         1977 |        5 |
|         1978 |        4 |
|         1979 |        7 |
|         1980 |        3 |
|         1981 |        8 |
|         1982 |        9 |
|         1983 |        4 |
|         1984 |        4 |
|         1985 |        7 |
|         1986 |        7 |
|         1987 |        3 |
|         1988 |        6 |
|         1989 |        6 |
|         1990 |        2 |
|         1991 |        4 |
|         1992 |        5 |
|         1993 |        6 |
|         1994 |        2 |
|         1995 |        2 |
|         1996 |       10 |
|         1997 |        6 |
|         1998 |        5 |
|         1999 |        4 |
+--------------+----------+
69 rows in set (0,00 sec)

mysql> 
mysql> select year(dbirth), gender, count(*) from clients
    -> group by year(dbirth), gender
    -> order by year(dbirth), gender;
+--------------+--------+----------+
| year(dbirth) | gender | count(*) |
+--------------+--------+----------+
|         1930 | M      |        5 |
|         1930 | F      |        1 |
|         1931 | M      |        1 |
|         1932 | M      |        3 |
|         1932 | F      |        3 |
|         1933 | M      |        2 |
|         1933 | F      |        2 |
|         1934 | M      |        2 |
|         1934 | F      |        2 |
|         1935 | M      |        3 |
|         1935 | F      |        6 |
|         1936 | M      |        4 |
|         1936 | F      |        2 |
|         1937 | M      |        4 |
|         1937 | F      |        3 |
|         1938 | M      |        2 |
|         1938 | F      |        1 |
|         1939 | F      |        5 |
|         1940 | M      |        3 |
|         1940 | F      |        1 |
|         1941 | M      |        3 |
|         1941 | F      |        4 |
|         1942 | M      |        3 |
|         1942 | F      |        2 |
|         1943 | M      |        4 |
|         1943 | F      |        1 |
|         1944 | M      |        3 |
|         1945 | M      |        2 |
|         1945 | F      |        3 |
|         1947 | M      |        2 |
|         1947 | F      |        4 |
|         1948 | M      |        2 |
|         1948 | F      |        2 |
|         1949 | M      |        6 |
|         1949 | F      |        1 |
|         1950 | M      |        2 |
|         1950 | F      |        1 |
|         1951 | M      |        4 |
|         1951 | F      |        4 |
|         1952 | M      |        3 |
|         1952 | F      |        2 |
|         1953 | M      |        2 |
|         1953 | F      |        2 |
|         1954 | M      |        3 |
|         1954 | F      |        2 |
|         1955 | M      |        6 |
|         1955 | F      |        4 |
|         1956 | M      |        2 |
|         1956 | F      |        3 |
|         1957 | M      |        2 |
|         1957 | F      |        4 |
|         1958 | M      |        3 |
|         1958 | F      |        2 |
|         1959 | M      |        1 |
|         1959 | F      |        3 |
|         1960 | M      |        1 |
|         1960 | F      |        1 |
|         1961 | M      |        7 |
|         1962 | M      |        2 |
|         1962 | F      |        3 |
|         1963 | M      |        5 |
|         1963 | F      |        1 |
|         1964 | M      |        5 |
|         1965 | M      |        5 |
|         1965 | F      |        4 |
|         1966 | M      |        2 |
|         1966 | F      |        2 |
|         1967 | M      |        7 |
|         1967 | F      |        5 |
|         1968 | M      |        4 |
|         1968 | F      |        6 |
|         1969 | M      |        2 |
|         1969 | F      |        2 |
|         1970 | M      |        3 |
|         1970 | F      |        3 |
|         1971 | M      |        2 |
|         1971 | F      |        3 |
|         1972 | M      |        5 |
|         1972 | F      |        7 |
|         1973 | M      |        5 |
|         1973 | F      |        4 |
|         1974 | M      |        3 |
|         1974 | F      |        2 |
|         1975 | M      |        2 |
|         1975 | F      |        5 |
|         1976 | M      |        1 |
|         1976 | F      |        4 |
|         1977 | M      |        3 |
|         1977 | F      |        2 |
|         1978 | M      |        2 |
|         1978 | F      |        2 |
|         1979 | M      |        5 |
|         1979 | F      |        2 |
|         1980 | M      |        2 |
|         1980 | F      |        1 |
|         1981 | M      |        4 |
|         1981 | F      |        4 |
|         1982 | M      |        4 |
|         1982 | F      |        5 |
|         1983 | M      |        3 |
|         1983 | F      |        1 |
|         1984 | M      |        4 |
|         1985 | M      |        4 |
|         1985 | F      |        3 |
|         1986 | M      |        5 |
|         1986 | F      |        2 |
|         1987 | M      |        2 |
|         1987 | F      |        1 |
|         1988 | M      |        4 |
|         1988 | F      |        2 |
|         1989 | M      |        2 |
|         1989 | F      |        4 |
|         1990 | F      |        2 |
|         1991 | M      |        1 |
|         1991 | F      |        3 |
|         1992 | M      |        4 |
|         1992 | F      |        1 |
|         1993 | M      |        5 |
|         1993 | F      |        1 |
|         1994 | M      |        1 |
|         1994 | F      |        1 |
|         1995 | F      |        2 |
|         1996 | M      |        7 |
|         1996 | F      |        3 |
|         1997 | M      |        4 |
|         1997 | F      |        2 |
|         1998 | M      |        2 |
|         1998 | F      |        3 |
|         1999 | M      |        1 |
|         1999 | F      |        3 |
+--------------+--------+----------+
130 rows in set (0,01 sec)

mysql> 

```



```

mysql> -- Подсчитайте количество клиентов рожденных по разным месяцам (например, в январе - 15, 
Query OK, 0 rows affected (0,00 sec)

mysql> -- в феврале - 4, и т.д.);
Query OK, 0 rows affected (0,00 sec)

mysql> select month(dbirth), count(*) from clients
    -> group by month(dbirth)
    -> order by month(dbirth);
+---------------+----------+
| month(dbirth) | count(*) |
+---------------+----------+
|             1 |       34 |
|             2 |       29 |
|             3 |       33 |
|             4 |       35 |
|             5 |       39 |
|             6 |       27 |
|             7 |       39 |
|             8 |       38 |
|             9 |       27 |
|            10 |       26 |
|            11 |       31 |
|            12 |       26 |
+---------------+----------+
12 rows in set (0,00 sec)

mysql> 

```



```

mysql> -- Определите: а) средний возраст по всем клиентам, б) минимальный возраст, в) максимальный возраст;
Query OK, 0 rows affected (0,00 sec)

mysql> select avg(timestampdiff(year, dbirth, curdate())) as avg_age
    -> from clients;
+---------+
| avg_age |
+---------+
| 60.8802 |
+---------+
1 row in set (0,00 sec)

mysql> 
mysql> select min(timestampdiff(year, dbirth, curdate())) as min_age
    -> from clients;
+---------+
| min_age |
+---------+
|      27 |
+---------+
1 row in set (0,00 sec)

mysql> 
mysql> select max(timestampdiff(year, dbirth, curdate())) as max_age
    -> from clients;
+---------+
| max_age |
+---------+
|      96 |
+---------+
1 row in set (0,00 sec)

mysql> 

```



```

mysql> with distinct_names as (
    ->     select distinct
    ->         case 
    ->             when dbirth >= '1960-01-01' and dbirth < '1970-01-01' then '1960-1969'
    ->             when dbirth >= '1970-01-01' and dbirth < '1980-01-01' then '1970-1979'
    ->             when dbirth >= '1980-01-01' and dbirth < '1990-01-01' then '1980-1989'
    ->             when dbirth >= '1990-01-01' and dbirth < '2000-01-01' then '1990-1999'
    ->         end as period,
    ->         name
    ->     from clients
    ->     where dbirth >= '1960-01-01' and dbirth < '2000-01-01'
    -> )
    -> select 
    ->     period,
    ->     json_arrayagg(name) as names_json
    -> from distinct_names
    -> group by period
    -> order by period;
+-----------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| period    | names_json                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
+-----------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 1960-1969 | ["Barbara", "Olive", "Clinton", "Beverly", "Kurt", "Ahti", "Kevin", "Bryan", "Clark", "Carrie", "Steven", "Nicholas", "Michelle", "Ronald", "Lewis", "Ruth", "Sharon", "Ethel", "Douglas", "Susan", "Alec", "Christopher", "Alan", "Jim", "Elizabeth", "Juri", "Sirje", "Betty", "Jonas", "Francine", "Jeffrey", "Phyllis", "Kristel", "John", "Enid", "Irene", "Terry", "Joseph", "Amos", "Rosemary", "Jeff", "Linda", "Donna", "Kenneth", "Loretta", "Sten", "Walter", "Cheryl", "Elidia", "Michael", "Arthur", "Thomas", "Bennie", "David"]                                                            |
| 1970-1979 | ["Krista", "Carol", "Jessica", "Janice", "Shirley", "Tara", "Allison", "Nancy", "Priit", "Nicholas", "Ricky", "Scott", "Inge", "Kelly", "Charles", "Tammy", "Kati", "Micheal", "Jean", "Jennifer", "Randy", "Anne", "Devin", "Daniel", "Austin", "Jan", "Maria", "Ruby", "Dennis", "Lawrence", "Jesus", "Ethel", "Kellie", "Whitney", "Mart", "Cora", "Patrick", "Siret", "Eddie", "Jeffrey", "Christine", "Christopher", "Clarissa", "Tom", "Ester", "Robert", "Amy", "Rick", "Michael", "Kaja", "Dianne", "Kaarel", "Marcus", "Corinna", "Erica", "Peep", "Mari", "Karen", "Brandon", "Terry", "Janet"] |
| 1980-1989 | ["Steven", "David", "Charles", "Tomasa", "Stephen", "Renae", "Glenda", "Sam", "Jesus", "John", "Frank", "Raymond", "Jason", "Lucile", "Lupe", "Rosemary", "Dawn", "Jerry", "Miranda", "Ronald", "Cindy", "Thomas", "Alan", "Guillermo", "Robert", "Chase", "Michael", "Zenaida", "Samuel", "Richard", "Sandra", "Jodie", "Brandi", "Mary", "Rick", "Eric", "Joan", "Arthur", "Janet", "Carly", "Humberto", "Kimberly", "Beverly", "Jennifer", "Ray", "Korey", "Linda", "Irving", "Willie", "Tom", "Donna", "Douglas"]                                                                                     |
| 1990-1999 | ["Penny", "Emily", "Tom", "Lowell", "Clarice", "Rae", "Fred", "Reina", "Jodie", "Christian", "Anthony", "Robert", "Morgan", "Booker", "Jose", "Goldie", "John", "Carl", "Brandy", "Raymond", "Janet", "Laura", "Deborah", "Connie", "Christine", "Alphonso", "Merlin", "Jeffrey", "James", "Elsie", "Salvatore", "Peggy", "Marie", "Jonathan", "Keith", "Evelyn", "Stephen", "Sherrie", "Elise", "Curtis", "George", "Richard", "Edward", "Betsy"]                                                                                                                                                        |
+-----------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
4 rows in set (0,00 sec)

mysql> 

```



```

mysql> -- Перечислите количество женщин и мужчин, рожденных в соответствующие периоды: 1940-1949, 1950-1959, 
Query OK, 0 rows affected (0,00 sec)

mysql> -- 1960-1969, 1970-1979.
Query OK, 0 rows affected (0,00 sec)

mysql> select
    ->     case 
    ->         when dbirth >= '1940-01-01' and dbirth < '1950-01-01' then '1940-1949'
    ->         when dbirth >= '1950-01-01' and dbirth < '1960-01-01' then '1950-1959'
    ->         when dbirth >= '1960-01-01' and dbirth < '1970-01-01' then '1960-1969'
    ->         when dbirth >= '1970-01-01' and dbirth < '1980-01-01' then '1970-1979'
    ->     end as period,
    ->     gender,
    ->     count(*)
    -> from clients
    -> where dbirth >= '1940-01-01' and dbirth < '1980-01-01'
    -> group by period, gender
    -> order by period, gender;
+-----------+--------+----------+
| period    | gender | count(*) |
+-----------+--------+----------+
| 1940-1949 | M      |       28 |
| 1940-1949 | F      |       18 |
| 1950-1959 | M      |       28 |
| 1950-1959 | F      |       27 |
| 1960-1969 | M      |       40 |
| 1960-1969 | F      |       24 |
| 1970-1979 | M      |       31 |
| 1970-1979 | F      |       34 |
+-----------+--------+----------+
8 rows in set (0,00 sec)

mysql> 

```