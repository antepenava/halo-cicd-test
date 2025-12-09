-- liquibase formatted sql
-- changeset HALO:1764246104400 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\halomail.sql
-- sqlcl_snapshot src/database/halo/jobs/halomail.sql:null:99f9f1804ac310caa1a44065ce4ed10761cda5ca:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."HALOMAIL"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => '"APEX_MAIL"."PUSH_QUEUE"',
        start_date          => timestamp '2018-03-20 16:13:00.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=2',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'This job pushes pending emails',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALOMAIL"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."HALOMAIL"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."HALOMAIL"');
end;
/

