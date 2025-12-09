-- liquibase formatted sql
-- changeset HALODB:1764246568179 stripComments:false  logicalFilePath:HALO-Codebase\halodb\jobs\check_refresh_of_the_crs_mv_job.sql
-- sqlcl_snapshot src/database/halodb/jobs/check_refresh_of_the_crs_mv_job.sql:null:ce216ea5333540c6610b8817bf3b672996428e15:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALODB"."CHECK_REFRESH_OF_THE_CRS_MV_JOB"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN GOM_CHECK_AND_TRIGGER_VW_GOM_CRS_REPORT_MATERIALIZED_REFRESH; END;',
        start_date          => timestamp '2025-05-28 17:45:38.414198',
        repeat_interval     => 'FREQ=MINUTELY; INTERVAL=10',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => null,
        auto_drop           => true,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."CHECK_REFRESH_OF_THE_CRS_MV_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."CHECK_REFRESH_OF_THE_CRS_MV_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALODB"."CHECK_REFRESH_OF_THE_CRS_MV_JOB"');
end;
/

