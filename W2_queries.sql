-- Query 1: Delhi district records for 2026 Q3 (SELECT + WHERE)
SELECT district, txn_count, amount FROM transactions
WHERE state = 'delhi' AND year = 2026 AND quarter = 3;

-- Query 2: Districts with over 100 million transactions in 2026 Q3 (WHERE)
SELECT state, district, txn_count FROM transactions
WHERE year = 2026 AND quarter = 3 AND txn_count > 100000000;

-- Query 3: Top 10 districts by transaction value in 2026 Q3 (ORDER BY)
SELECT state, district, amount FROM transactions
WHERE year = 2026 AND quarter = 3
ORDER BY amount DESC LIMIT 10;

-- Query 4: Total transactions per state per year (GROUP BY + SUM)
SELECT state, year, SUM(txn_count) AS total_txns FROM transactions
GROUP BY state, year ORDER BY state, year;

-- Query 5: District count and average registered users per state, 2026 Q3 (COUNT, AVG)
SELECT state, COUNT(*) AS districts, AVG(registered_users) AS avg_users FROM users
WHERE year = 2026 AND quarter = 3
GROUP BY state;

-- Query 6: States with more than 1 billion transactions in 2026 Q3 (HAVING)
SELECT state, SUM(txn_count) AS total_txns FROM transactions
WHERE year = 2026 AND quarter = 3
GROUP BY state HAVING SUM(txn_count) > 1000000000;

-- Query 7: Districts with the fewest transactions per registered user (INNER JOIN)
SELECT t.state, t.district, 1.0 * t.txn_count / u.registered_users AS txns_per_user
FROM transactions t
INNER JOIN users u ON t.state = u.state AND t.district = u.district
  AND t.year = u.year AND t.quarter = u.quarter
WHERE t.year = 2026 AND t.quarter = 3
ORDER BY txns_per_user LIMIT 20;

-- Query 8: Retail share of transactions by state, 2026 Q3 (INNER JOIN)
SELECT r.state, 100.0 * r.txn_count / s.total AS retail_pct
FROM categories r
INNER JOIN (SELECT state, SUM(txn_count) AS total FROM categories
            WHERE year = 2026 AND quarter = 3 GROUP BY state) s ON r.state = s.state
WHERE r.category = 'Retail' AND r.year = 2026 AND r.quarter = 3
ORDER BY retail_pct;

-- Query 9: Keep every 2026 Q3 district, with its value a year earlier if present (LEFT JOIN)
SELECT now.state, now.district, now.amount, prev.amount AS amount_last_year
FROM transactions now
LEFT JOIN transactions prev ON prev.state = now.state AND prev.district = now.district
  AND prev.year = 2025 AND prev.quarter = 3
WHERE now.year = 2026 AND now.quarter = 3;

-- Query 10: Districts above the average district transaction count (subquery)
SELECT state, district, txn_count FROM transactions
WHERE year = 2026 AND quarter = 3
  AND txn_count > (SELECT AVG(txn_count) FROM transactions WHERE year = 2026 AND quarter = 3);

-- SQL Murder Mystery Solution
SELECT p.id, p.name FROM person p
JOIN drivers_license d ON p.license_id = d.id
JOIN get_fit_now_member m ON m.person_id = p.id
JOIN get_fit_now_check_in ci ON ci.membership_id = m.id
WHERE m.id LIKE '48Z%' AND m.membership_status = 'gold'
  AND d.plate_number LIKE '%H42W%' AND ci.check_in_date = 20180109;

-- Mystery, second step: who hired the killer
SELECT p.name, COUNT(*) AS concerts
FROM person p
JOIN drivers_license d ON d.id = p.license_id
JOIN income i ON i.ssn = p.ssn
JOIN facebook_event_checkin f ON f.person_id = p.id
WHERE d.gender = 'female' AND d.hair_color = 'red' AND d.height BETWEEN 65 AND 67
  AND d.car_make = 'Tesla' AND d.car_model = 'Model S'
  AND f.event_name = 'SQL Symphony Concert' AND f.date BETWEEN 20171201 AND 20171231
GROUP BY p.id, p.name HAVING COUNT(*) = 3;
