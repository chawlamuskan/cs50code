-- Keep a log of any SQL queries you execute as you solve the mystery.

-- description
SELECT description
FROM crime_scene_reports
WHERE day = 28
AND month = 7
AND year = 2023
AND street = 'Humphrey Street';
-- took place 10:15am at H S bakery; three witnesses present at time; mentioned bakery
-- littering 16:36 no witness


-- witnesses at bakery
SELECT name, transcript
FROM interviews
WHERE day = 28
AND month = 7
AND year = 2023;
-- Ruth - within ten min, saw thief getting in car in bakery parking lot and driving away; check security footage in that time
-- Eugene - someone he recognized, doesnt remember name; earlier this morning, before arriving at bakery, walking by ATM Leggett Street n saw thief withdrawing money
-- Raymond - as he was leaving, called someone who talked for less than a minute; planning the earliest flight out of fiftyville tmrw; thief asked to purchase flight tickes

-- atm transaction
SELECT account_number, atm_location, transaction_type, amount
FROM atm_transactions
WHERE day = 28
AND month = 7
AND year = 2023
AND atm_location = 'Leggett Street';

-- | 28500762       | Leggett Street | withdraw         | 48     |
-- | 28296815       | Leggett Street | withdraw         | 20     |
-- | 76054385       | Leggett Street | withdraw         | 60     |
-- | 49610011       | Leggett Street | withdraw         | 50     |
-- | 16153065       | Leggett Street | withdraw         | 80     |
-- | 86363979       | Leggett Street | deposit          | 10     |
-- | 25506511       | Leggett Street | withdraw         | 20     |
-- | 81061156       | Leggett Street | withdraw         | 30     |
-- | 26013199       | Leggett Street | withdraw         | 35     |


-- atm people
SELECT people.name, atm_transactions.transaction_type
FROM people
JOIN bank_accounts ON bank_accounts.person_id = people.id
JOIN atm_transactions ON atm_transactions.account_number = bank_accounts.account_number
WHERE atm_transactions.year = 2023
AND atm_transactions.month = 7
AND atm_transactions.day = 28
AND atm_location = 'Leggett Street'
AND atm_transactions.transaction_type = 'withdraw'
AND ;

--Bruce, Diana, Iman

-- security footage
SELECT *
FROM bakery_security_logs
WHERE year = 2023
AND month = 7
AND day = 28
AND hour = 10
AND minute <= 25;

-- id  | year | month | day | hour | minute | activity | license_plate |
-- +-----+------+-------+-----+------+--------+----------+---------------+
-- | 258 | 2023 | 7     | 28  | 10   | 8      | entrance | R3G7486       |
-- | 259 | 2023 | 7     | 28  | 10   | 14     | entrance | 13FNH73       |
-- | 260 | 2023 | 7     | 28  | 10   | 16     | exit     | 5P2BI95       |
-- | 261 | 2023 | 7     | 28  | 10   | 18     | exit     | 94KL13X       |
-- | 262 | 2023 | 7     | 28  | 10   | 18     | exit     | 6P58WS2       |
-- | 263 | 2023 | 7     | 28  | 10   | 19     | exit     | 4328GD8       |
-- | 264 | 2023 | 7     | 28  | 10   | 20     | exit     | G412CB7       |
-- | 265 | 2023 | 7     | 28  | 10   | 21     | exit     | L93JTIZ       |
-- | 266 | 2023 | 7     | 28  | 10   | 23     | exit     | 322W7JE       |
-- | 267 | 2023 | 7     | 28  | 10   | 23     | exit     | 0NTHK55       |


-- license plate person
SELECT bakery_security_logs.activity, bakery_security_logs.license_plate, people.name
FROM people
JOIN bakery_security_logs ON bakery_security_logs.license_plate = people.license_plate
WHERE bakery_security_logs.year = 2023
AND  bakery_security_logs.month = 7
AND  bakery_security_logs.day = 28
AND  bakery_security_logs.hour = 10
AND  bakery_security_logs.minute >= 15
AND  bakery_security_logs.minute <= 25;

-- ALTER TABLE phone_calls
-- ADD caller_name text;

-- ALTER TABLE phone_calls
-- AND receiver_name text;

-- phone
UPDATE phone_calls
SET caller_name = people.name
FROM people
WHERE phone_calls.caller = people.phone_number;

UPDATE phone_calls
SET receiver_name = people.name
FROM people
WHERE phone_calls.receiver = people.phone_number;

-- phone calls
SELECT caller, caller_name, receiver, receiver_name
FROM phone_calls
WHERE year = 2023
AND month = 7
AND day = 28
AND duration <= 60;


UPDATE flights
SET origin_airport_id = airports.city
FROM airports
WHERE flights.origin_airport_id =airports.id;

UPDATE flights
SET destination_airport_id = airports.city
FROM airports
WHERE flights.destination_airport_id = airports.id;

-- flight
SELECT *
FROM flights
WHERE year = 2023
AND month = 7
AND day = 29
ORDER BY hour ASC
LIMIT 1;

SELECT flights.destination_airport_id, name, phone_number, license_plate
FROM people
JOIN passengers ON people.passport_number = passengers.passort_number
JOIN flights ON flights.id = passengers.flight_id
WHERE flights.id = 36
ORDER BY flights.hour ASC;

SELECT name
FROM people
JOIN passengers ON people.passport_number = passengers.passort_number
JOIN flights ON flights.id = passengers.flight_id
WHERE (flights.year = 2023 AND flights.month = 7 AND flights.day = 29 AND flight.id = 36)
AND name IN
(SELECT phone_calls.caller_name FROM phone calls
WHERE year = 2023
AND month = 7
AND day = 28
AND duration < 60)
AND name IN
(SELECT people.name FROM people
JOIN bank_accounts ON bank_accounts.person_id = people.id
JOIN atm_transactions ON atm_transactions.account_number = bank_accounts.account_number
WHERE atm_transactions.year = 2023
AND atm_transactions.month = 7
AND atm_transactions.day = 28
AND atm_location = 'Leggett Street'
AND atm_transactions.transaction_type = 'withdraw')
AND name IN
(SELECT people.name from people
JOIN bakery_security_logs ON bakery_security_logs.license_plate = people.license_plate
WHERE bakery_security_logs.year = 2023
AND  bakery_security_logs.month = 7
AND  bakery_security_logs.day = 28
AND  bakery_security_logs.hour = 10
AND  bakery_security_logs.minute >= 15
AND  bakery_security_logs.minute <= 25);
