-- liquibase formatted sql
-- changeset HALO:1764246104636 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_icsr_case_per_line_refresh.sql
-- sqlcl_snapshot src/database/halo/jobs/job_icsr_case_per_line_refresh.sql:null:d864605a71aa90941aaf262392460eaf8d7e7123:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_ICSR_CASE_PER_LINE_REFRESH"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.PKG_MART_CASE_PER_LINE_IMPORT.PROC_INCR_LOAD',
        start_date          => timestamp '2024-08-21 14:16:31.881614',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 2 hours',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_CASE_PER_LINE_REFRESH"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_CASE_PER_LINE_REFRESH"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

