-- liquibase formatted sql
-- changeset HALO:1764246104051 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\gom_remove_expired_case_locks_job.sql
-- sqlcl_snapshot src/database/halo/jobs/gom_remove_expired_case_locks_job.sql:null:24963900b2f9af2fc8cdaa6163344e48115d2784:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_REMOVE_EXP_CASE_LOCKS_MT',
        start_date          => timestamp '2018-10-03 21:48:09.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Release record locks for inactive users',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB"');
end;
/

