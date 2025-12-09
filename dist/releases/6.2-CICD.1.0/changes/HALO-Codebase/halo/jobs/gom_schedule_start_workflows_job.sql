-- liquibase formatted sql
-- changeset HALO:1764246104112 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\gom_schedule_start_workflows_job.sql
-- sqlcl_snapshot src/database/halo/jobs/gom_schedule_start_workflows_job.sql:null:b9b272fc551f83b346bbf9ea12be536126bfd8fa:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GOM_SCHEDULE_START_WORKFLOWS_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_SCHEDULE_START_WFS_MT',
        start_date          => timestamp '2018-06-05 19:45:48.0',
        repeat_interval     => 'FREQ=HOURLY;INTERVAL=12',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job handles the restart of records based on HALO Scheduler configurations',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_SCHEDULE_START_WORKFLOWS_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_SCHEDULE_START_WORKFLOWS_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."GOM_SCHEDULE_START_WORKFLOWS_JOB"');
end;
/

