-- liquibase formatted sql
-- changeset HALO:1764246103937 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\gom_get_textract_files_job.sql
-- sqlcl_snapshot src/database/halo/jobs/gom_get_textract_files_job.sql:null:7598bde123af8e257092087ba3598b46adaa7fcf:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."GOM_GET_TEXTRACT_FILES_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_GET_TEXTRACT_FILES_MT',
        start_date          => timestamp '2018-10-03 21:48:09.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=1',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Get files for textract intake',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_GET_TEXTRACT_FILES_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."GOM_GET_TEXTRACT_FILES_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

