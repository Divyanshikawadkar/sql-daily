/*QUESTION - 01 (HACKERRANK)
https://www.hackerrank.com/challenges/weather-observation-station-4/problem?isFullScreen=true
Find the difference between the total number of CITY entries in the table and the number of distinct CITY entries in the table.
The STATION table is described as follows:

Table Name: STATION
    ID NUMBER,
    CITY VARCHAR2(21),
    STATE VARCHAR2(2),
    LAT_N NUMBER,
    LONG_W NUMBER

where LAT_N is the northern latitude and LONG_W is the western longitude.
For example, if there are three records in the table with CITY values 'New York', 'New York', 'Bengalaru',
 there are 2 different city names: 'New York' and 'Bengalaru'. The query returns 1, because 
 total_number_of_records - number_of_unique_records = 3 - 2 = 1*/
SELECT COUNT(CITY) - COUNT(DISTINCT CITY) from STATION
--OUTPUT - 13
-------------------------------------------------------------------------------------------------------------------
/*
QUE-2
Query the two cities in STATION with the shortest and longest CITY names, as well as their respective lengths (i.e.: number of characters in the name). If there is more than one smallest or largest city, choose the one that comes first when ordered alphabetically.
The STATION table is described as follows:

where LAT_N is the northern latitude and LONG_W is the western longitude.
Sample Input
For example, CITY has four entries: DEF, ABC, PQRS and WXY.

Sample Output
ABC 3
PQRS 4
Explanation

When ordered alphabetically, the CITY names are listed as ABC, DEF, PQRS, and WXY, with lengths 3,3,4,3  and . The longest name
 is PQRS, but there are 3 options for shortest named city. Choose ABC, because it comes first alphabetically.

Note
You can write two separate queries to get the desired output. It need not be a single query.

Your Output (stdout)
Marine On Saint Croix 21
Amo 3
*/
SELECT TOP 1 CITY, LEN(CITY)as long from STATION
ORDER BY long DESC,
CITY ASC;

SELECT TOP 1 CITY, LEN(CITY)as short from STATION
ORDER BY short ASC,
CITY ASC;
-------------------------------------------------------------------------------------------------------------------

/*QUE-03 - Query the list of CITY names starting with vowels (i.e., a, e, i, o, or u) from STATION. Your result cannot contain duplicates.
https://www.hackerrank.com/challenges/weather-observation-station-6/problem */
SELECT DISTINCT CITY 
FROM STATION 
WHERE LOWER(CITY) LIKE 'a%' 
   OR LOWER(CITY) LIKE 'e%' 
   OR LOWER(CITY) LIKE 'i%' 
   OR LOWER(CITY) LIKE 'o%' 
   OR LOWER(CITY) LIKE 'u%';
