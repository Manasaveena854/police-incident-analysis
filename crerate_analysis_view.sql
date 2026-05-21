select count(*) from police_incidents;

#To convert start_time from text to ----- proper time_stamp
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'police_incidents'
AND column_name = 'start_time';

SELECT start_time::timestamp
FROM public.police_incidents
LIMIT 10;

ALTER TABLE public.police_incidents
ALTER COLUMN start_time TYPE timestamp
USING start_time::timestamp;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'police_incidents'
AND column_name = 'start_time';

SELECT start_time
FROM public.police_incidents
LIMIT 10;

#create the analysis view

CREATE OR REPLACE VIEW public.v_incidents_basic AS
SELECT
  incident_id,
  start_time,
  date_trunc('day', start_time) AS incident_date,
  EXTRACT(HOUR FROM start_time) AS incident_hour,
  EXTRACT(DOW FROM start_time) AS day_of_week_num,
  TRIM(TO_CHAR(start_time, 'Day')) AS day_of_week_name,
  initial_type,
  close_type,
  priority,
  city,
  zip
FROM public.police_incidents;

SELECT *
FROM public.v_incidents_basic
LIMIT 10;

