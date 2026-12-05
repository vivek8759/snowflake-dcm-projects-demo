-- Analytics layer: one dynamic table, then views on top.

DEFINE DYNAMIC TABLE MEETUP{{env_suffix}}.ANALYTICS.EVENT_TURNOUT
  WAREHOUSE = MEETUP_WH{{env_suffix}}
  TARGET_LAG = 'DOWNSTREAM'
  INITIALIZE = 'ON_SCHEDULE'
  COMMENT = 'One row per event: RSVPs, check-ins, show-up rate'
AS
SELECT e.EVENT_ID, e.CITY, e.EVENT_DATE, e.TITLE, e.CAPACITY,
       COUNT(r.RSVP_ID)       AS RSVPS,
       COUNT_IF(r.CHECKED_IN) AS CHECK_INS,
       ROUND(100 * COUNT_IF(r.CHECKED_IN) / NULLIF(COUNT(r.RSVP_ID), 0), 1) AS SHOW_UP_PCT
FROM MEETUP{{env_suffix}}.RAW.EVENTS e
LEFT JOIN MEETUP{{env_suffix}}.RAW.RSVPS r ON r.EVENT_ID = e.EVENT_ID
GROUP BY e.EVENT_ID, e.CITY, e.EVENT_DATE, e.TITLE, e.CAPACITY;

DEFINE VIEW MEETUP{{env_suffix}}.ANALYTICS.V_CITY_LEADERBOARD
  COMMENT = 'Cities ranked by people who actually showed up'
AS
SELECT CITY,
       COUNT(*)       AS EVENTS,
       SUM(RSVPS)     AS RSVPS,
       SUM(CHECK_INS) AS CHECK_INS,
       ROUND(100 * SUM(CHECK_INS) / NULLIF(SUM(RSVPS), 0), 1) AS SHOW_UP_PCT
FROM MEETUP{{env_suffix}}.ANALYTICS.EVENT_TURNOUT
GROUP BY CITY;

DEFINE VIEW MEETUP{{env_suffix}}.ANALYTICS.V_DEBUG_RSVPS
  COMMENT = 'Temporary debug view. Nobody should depend on this.'
AS
SELECT * FROM MEETUP{{env_suffix}}.RAW.RSVPS;
