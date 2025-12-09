-- liquibase formatted sql
-- changeset HALO:1764246104347 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\haloescalationmails.sql
-- sqlcl_snapshot src/database/halo/jobs/haloescalationmails.sql:null:bf49cad2d72be25eae86330f8166448c79b49778:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."HALOESCALATIONMAILS"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_ESCALATE_OVERDUE_TASKS_MT',
        start_date          => timestamp '2018-06-25 20:27:13.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job sends for late tasks (escalation emails)',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALOESCALATIONMAILS"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALOESCALATIONMAILS"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

