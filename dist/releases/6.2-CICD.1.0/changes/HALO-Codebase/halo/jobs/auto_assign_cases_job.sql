-- liquibase formatted sql
-- changeset HALO:1764246103658 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\auto_assign_cases_job.sql
-- sqlcl_snapshot src/database/halo/jobs/auto_assign_cases_job.sql:null:00ae71eec7452d4b36399ae1dd738bab6d932164:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."AUTO_ASSIGN_CASES_JOB"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.AUTO_ASSIGN_CASES_MT',
        start_date          => timestamp '2020-01-01 08:00:00.0',
        repeat_interval     => 'FREQ=DAILY;INTERVAL=1',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job checks the healt of the automation queue',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."AUTO_ASSIGN_CASES_JOB"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."AUTO_ASSIGN_CASES_JOB"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."AUTO_ASSIGN_CASES_JOB"');
end;
/

