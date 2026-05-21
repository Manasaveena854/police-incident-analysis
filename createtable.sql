CREATE TABLE police_incidents (
    incident_id TEXT,
    crime_reports TEXT,
    crash_reports TEXT,
    start_time TEXT,
    end_time TEXT,
    priority TEXT,
    initial_type TEXT,
    close_type TEXT,
    address TEXT,
    city TEXT,
    state TEXT,
    zip TEXT,
    longitude TEXT,
    latitude TEXT,
    police_district_number TEXT,
    beat TEXT,
    pra TEXT,
    calltime_callroute TEXT,
    calltime_dispatch TEXT,
    calltime_arrive TEXT,
    calltime_cleared TEXT,
    callroute_dispatch TEXT,
    dispatch_arrive TEXT,
    arrive_cleared TEXT,
    disposition_desc TEXT,
    location TEXT
);
select * from police_incidents;



