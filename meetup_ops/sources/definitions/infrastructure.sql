-- Compute, database and schemas. {{env_suffix}} and {{wh_size}} come from manifest.yml.

DEFINE WAREHOUSE MEETUP_WH{{env_suffix}}
WITH
  WAREHOUSE_SIZE = '{{wh_size}}'
  AUTO_SUSPEND = 60
  COMMENT = 'Refreshes the meetup pipeline';

DEFINE DATABASE MEETUP{{env_suffix}}
  COMMENT = 'Meetup community data, managed by DCM';

DEFINE SCHEMA MEETUP{{env_suffix}}.RAW       COMMENT = 'Landing tables';
DEFINE SCHEMA MEETUP{{env_suffix}}.ANALYTICS COMMENT = 'What people actually query';
