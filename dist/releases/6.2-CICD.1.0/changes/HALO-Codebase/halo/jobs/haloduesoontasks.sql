-- liquibase formatted sql
-- changeset HALO:1764246104279 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\haloduesoontasks.sql
-- sqlcl_snapshot src/database/halo/jobs/haloduesoontasks.sql:null:dfa17526eb0e1836b6b145c6634494bba2ca288c:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."HALODUESOONTASKS"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_NOTIFY_DUE_SOON_TASKS_MT',
        start_date          => timestamp '2018-06-25 20:27:13.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job sends mails for tasks which are due soon',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALODUESOONTASKS"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALODUESOONTASKS"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."HALODUESOONTASKS"');
end;
/

