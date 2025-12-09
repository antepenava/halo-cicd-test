-- liquibase formatted sql
-- changeset HALO:1764246104836 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_icsr_report_dimension.sql
-- sqlcl_snapshot src/database/halo/jobs/job_icsr_report_dimension.sql:null:78bb7d004a11a5fd8d0d61ea5e0e56987d4ea1da:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_ICSR_REPORT_DIMENSION"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN
    HALO.PKG_MART_REVISION_PER_LINE_IMPORT.PROC_INCR_LOAD;
    HALO.PKG_MART_EVNT_PROD_LINE_IMPORT.PROC_INCR_LOAD;
    HALO.PKG_MART_CASE_PER_LINE_IMPORT.PROC_INCR_LOAD;
    HALO.PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_INCR_LOAD;
    HALO.PKG_MART_ACTIVITIES_PER_LINE_IMPORT.PROC_INCR_LOAD;
    END;',
        start_date          => timestamp '2024-10-07 09:49:40.698704',
        repeat_interval     => 'FREQ=HOURLY; INTERVAL=6',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 6 hours',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_REPORT_DIMENSION"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_ICSR_REPORT_DIMENSION"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

