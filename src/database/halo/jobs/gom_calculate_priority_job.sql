begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GOM_CALCULATE_PRIORITY_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_CALCULATE_PRIORITY_MT',
        start_date          => timestamp '2020-01-01 08:00:00.0',
        repeat_interval     => 'FREQ=DAILY;INTERVAL=1',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job checks the healt of the automation queue',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_CALCULATE_PRIORITY_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_CALCULATE_PRIORITY_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."GOM_CALCULATE_PRIORITY_JOB"');
end;
/


-- sqlcl_snapshot {"hash":"cf2963aa1a2cf5a3f271838f2a4b9cfc25dcac0d","type":"JOB","name":"GOM_CALCULATE_PRIORITY_JOB","schemaName":"HALO","sxml":""}