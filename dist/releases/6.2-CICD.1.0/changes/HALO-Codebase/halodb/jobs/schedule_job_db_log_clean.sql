-- liquibase formatted sql
-- changeset HALODB:1764246568466 stripComments:false  logicalFilePath:HALO-Codebase\halodb\jobs\schedule_job_db_log_clean.sql
-- sqlcl_snapshot src/database/halodb/jobs/schedule_job_db_log_clean.sql:null:5bc2f706d8e1cf40f9d3b45c5bd9110bc05fb721:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALODB"."SCHEDULE_JOB_DB_LOG_CLEAN"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'HALO_DB_LOGROTATE.CLEAN;',
        start_date          => timestamp '2025-08-02 04:00:00.0',
        repeat_interval     => 'FREQ=DAILY; BYHOUR=03',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Job created by Package HALO_DB_LOGROTATE on 20250801 16:57:32',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."SCHEDULE_JOB_DB_LOG_CLEAN"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."SCHEDULE_JOB_DB_LOG_CLEAN"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALODB"."SCHEDULE_JOB_DB_LOG_CLEAN"');
end;
/

