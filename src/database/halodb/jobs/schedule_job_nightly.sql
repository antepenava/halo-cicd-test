begin
    dbms_scheduler.create_job(
        job_name            => '"HALODB"."SCHEDULE_JOB_NIGHTLY"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'HALODB.JOB_NIGHTLY;',
        start_date          => timestamp '2023-04-21 21:30:00.0',
        repeat_interval     => 'FREQ=DAILY;INTERVAL=1',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Job created by script on 20230420094437',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."SCHEDULE_JOB_NIGHTLY"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."SCHEDULE_JOB_NIGHTLY"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/


-- sqlcl_snapshot {"hash":"b3645e38beadb40bda984ac5e4a78946d6d49e5a","type":"JOB","name":"SCHEDULE_JOB_NIGHTLY","schemaName":"HALODB","sxml":""}