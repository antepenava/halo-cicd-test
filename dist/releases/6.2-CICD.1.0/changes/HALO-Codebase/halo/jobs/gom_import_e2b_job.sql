-- liquibase formatted sql
-- changeset HALO:1764246103992 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\gom_import_e2b_job.sql
-- sqlcl_snapshot src/database/halo/jobs/gom_import_e2b_job.sql:null:cf49841ca491137cdef51458ded4e54aa82ca00c:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GOM_IMPORT_E2B_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_GET_E2B_FILES_MT',
        start_date          => timestamp '2018-10-03 21:48:09.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=2',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Retrieve E2B files from inbox',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_IMPORT_E2B_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_IMPORT_E2B_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."GOM_IMPORT_E2B_JOB"');
end;
/

