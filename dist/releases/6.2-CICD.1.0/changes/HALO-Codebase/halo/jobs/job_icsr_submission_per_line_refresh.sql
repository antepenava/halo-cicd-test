-- liquibase formatted sql
-- changeset HALO:1764246104970 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_icsr_submission_per_line_refresh.sql
-- sqlcl_snapshot src/database/halo/jobs/job_icsr_submission_per_line_refresh.sql:null:12e78b489aa0ff124c425f5b1f01785c1a76082d:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_ICSR_SUBMISSION_PER_LINE_REFRESH"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN
HALO.PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_INCR_LOAD();
END;',
        start_date          => timestamp '2024-09-19 07:48:48.612848',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 10 minutes',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_SUBMISSION_PER_LINE_REFRESH"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_SUBMISSION_PER_LINE_REFRESH"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

