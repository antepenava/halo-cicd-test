-- liquibase formatted sql
-- changeset HALO:1764246104540 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_icsr_activities_per_line_refresh.sql
-- sqlcl_snapshot src/database/halo/jobs/job_icsr_activities_per_line_refresh.sql:null:6a7412de2f088ec0c884e75b8e8e3665338ebdaf:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_ICSR_ACTIVITIES_PER_LINE_REFRESH"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.PKG_MART_ACTIVITIES_PER_LINE_IMPORT.PROC_INCR_LOAD',
        start_date          => timestamp '2024-09-18 13:53:21.103756',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 2 hourly',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_ACTIVITIES_PER_LINE_REFRESH"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_ACTIVITIES_PER_LINE_REFRESH"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

