-- liquibase formatted sql
-- changeset HALO:1764246105037 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_proc_icsr_rep_prod_event_incr.sql
-- sqlcl_snapshot src/database/halo/jobs/job_proc_icsr_rep_prod_event_incr.sql:null:4ed7526e545073abdea8cb0debb306e85e548102:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_PROC_ICSR_REP_PROD_EVENT_INCR"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.PROC_ICSR_REP_PROD_EVENT_INCR',
        start_date          => timestamp '2024-07-09 12:47:01.780942',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=10',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Refreshes data for the signal module',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_PROC_ICSR_REP_PROD_EVENT_INCR"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_PROC_ICSR_REP_PROD_EVENT_INCR"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."JOB_PROC_ICSR_REP_PROD_EVENT_INCR"');
end;
/

