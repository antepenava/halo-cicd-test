-- liquibase formatted sql
-- changeset HALO:1764246105297 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\sdb_get_submission_status_job.sql
-- sqlcl_snapshot src/database/halo/jobs/sdb_get_submission_status_job.sql:null:0ebda3163bbf3820d2f3631501d8b680dcd8d488:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."SDB_GET_SUBMISSION_STATUS_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.SDB_GET_SUBMISSION_STATUS_MT',
        start_date          => timestamp '2023-03-15 12:05:28.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=2',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job handles incoming submission records',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."SDB_GET_SUBMISSION_STATUS_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."SDB_GET_SUBMISSION_STATUS_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."SDB_GET_SUBMISSION_STATUS_JOB"');
end;
/

