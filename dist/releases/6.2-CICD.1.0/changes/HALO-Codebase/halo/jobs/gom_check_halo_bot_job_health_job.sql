-- liquibase formatted sql
-- changeset HALO:1764246103886 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\gom_check_halo_bot_job_health_job.sql
-- sqlcl_snapshot src/database/halo/jobs/gom_check_halo_bot_job_health_job.sql:null:bdf3ecf5fb8aae8f322d45d25e835caaac1464df:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_CHECK_HALO_BOT_JOB_HEALTH_MT',
        start_date          => timestamp '2023-03-15 12:05:28.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=20',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job checks the healt of the automation queue',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB"');
end;
/

