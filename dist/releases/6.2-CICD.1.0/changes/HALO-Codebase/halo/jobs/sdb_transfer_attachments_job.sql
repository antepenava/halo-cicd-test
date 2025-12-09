-- liquibase formatted sql
-- changeset HALO:1764246105355 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\sdb_transfer_attachments_job.sql
-- sqlcl_snapshot src/database/halo/jobs/sdb_transfer_attachments_job.sql:null:f25087b232377c186d0f7ccc4e4a0e7efa47bed5:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."SDB_TRANSFER_ATTACHMENTS_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.SDB_TRANSFER_ATTACHMENTS_MT',
        start_date          => timestamp '2018-10-03 21:48:09.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=2',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Transfer Submission Attachments to S3',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."SDB_TRANSFER_ATTACHMENTS_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."SDB_TRANSFER_ATTACHMENTS_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."SDB_TRANSFER_ATTACHMENTS_JOB"');
end;
/

