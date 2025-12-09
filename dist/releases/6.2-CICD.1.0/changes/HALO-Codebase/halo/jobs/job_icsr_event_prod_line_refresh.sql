-- liquibase formatted sql
-- changeset HALO:1764246104739 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_icsr_event_prod_line_refresh.sql
-- sqlcl_snapshot src/database/halo/jobs/job_icsr_event_prod_line_refresh.sql:null:f59858fb79ea57a9e636b4df4bf0439fe98dd9d9:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_ICSR_EVENT_PROD_LINE_REFRESH"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.PKG_MART_EVNT_PROD_LINE_IMPORT.PROC_INCR_LOAD',
        start_date          => timestamp '2024-08-07 07:46:02.313475',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 4 hours',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_EVENT_PROD_LINE_REFRESH"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_EVENT_PROD_LINE_REFRESH"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

