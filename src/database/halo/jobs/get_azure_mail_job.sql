begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GET_AZURE_MAIL_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GET_AZURE_MAIL',
        start_date          => timestamp '2022-09-01 02:00:00.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=1',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Retrieve Azure Inbox email items',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GET_AZURE_MAIL_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GET_AZURE_MAIL_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."GET_AZURE_MAIL_JOB"');
end;
/


-- sqlcl_snapshot {"hash":"cd87b72af098b6064884a96e0ac01b674caadd02","type":"JOB","name":"GET_AZURE_MAIL_JOB","schemaName":"HALO","sxml":""}