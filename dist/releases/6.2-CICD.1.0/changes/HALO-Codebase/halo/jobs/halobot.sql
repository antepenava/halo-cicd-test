-- liquibase formatted sql
-- changeset HALO:1764246104223 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\halobot.sql
-- sqlcl_snapshot src/database/halo/jobs/halobot.sql:null:88d0b98c98c9ced22d5ff26830a802454815f1a2:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."HALOBOT"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_HALOBOT_JOB_MT',
        start_date          => timestamp '2018-03-16 17:01:00.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=2',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Overall automation pushing configured Automation task steps (see dedicated log file for details)',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALOBOT"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALOBOT"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."HALOBOT"');
end;
/

