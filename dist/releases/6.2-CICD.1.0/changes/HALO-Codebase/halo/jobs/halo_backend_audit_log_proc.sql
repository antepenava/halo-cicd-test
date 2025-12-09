-- liquibase formatted sql
-- changeset HALO:1764246104165 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\halo_backend_audit_log_proc.sql
-- sqlcl_snapshot src/database/halo/jobs/halo_backend_audit_log_proc.sql:null:a4bd5090a6edcea8173f6c9d63e0e04f762faa17:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."HALO_BACKEND_AUDIT_LOG_PROC"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_BACKEND_AUDIT_LOG_MT',
        start_date          => timestamp '2020-12-01 01:00:01.0',
        repeat_interval     => 'FREQ=HOURLY;INTERVAL=24',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Process the HALO audit log backend (cleanup pending records)',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALO_BACKEND_AUDIT_LOG_PROC"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALO_BACKEND_AUDIT_LOG_PROC"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."HALO_BACKEND_AUDIT_LOG_PROC"');
end;
/

