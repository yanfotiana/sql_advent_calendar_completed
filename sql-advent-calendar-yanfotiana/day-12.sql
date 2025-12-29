-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

SELECT *
FROM (
  SELECT
    u.user_name,
    DATE(m.sent_at) AS date_sent,
    COUNT(m.message_id) AS total_messages,
    RANK () OVER (PARTITION BY DATE(m.sent_at) ORDER BY COUNT(m.message_id) DESC) AS activity_rank
  FROM npn_users AS u
  JOIN npn_messages AS m
  ON u.user_id = m.sender_id
  GROUP BY user_name, date_sent) ranked
WHERE activity_rank = 1
