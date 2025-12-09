-- liquibase formatted sql
-- changeset HALO:1764246103713 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\custom_notifications_backend_job.sql
-- sqlcl_snapshot src/database/halo/jobs/custom_notifications_backend_job.sql:null:80e7a63ea2f7bbaadac11c85e30675284e96bfd7:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."CUSTOM_NOTIFICATIONS_BACKEND_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_TASK_CUST_NOTIF_BACKEND_MT',
        start_date          => timestamp '2018-10-03 04:00:00.0',
        repeat_interval     => 'FREQ=HOURLY;INTERVAL=24',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Send custom notification emails configured in the workflow task configurations',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."CUSTOM_NOTIFICATIONS_BACKEND_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."CUSTOM_NOTIFICATIONS_BACKEND_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."CUSTOM_NOTIFICATIONS_BACKEND_JOB"');
end;
/

