-- liquibase formatted sql
-- changeset HALODB:1764246568266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\jobs\job_mpd_event_queue.sql
-- sqlcl_snapshot src/database/halodb/jobs/job_mpd_event_queue.sql:null:6dee5344c8e8668b703280881dac1384f2af5685:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALODB"."JOB_MPD_EVENT_QUEUE"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'EVENT_MANAGEMENT_ROOT.PROCESS_QUEUE;',
        start_date          => timestamp '2025-09-04 09:14:16.882059',
        repeat_interval     => 'FREQ=DAILY;BYHOUR=7,8,9,10,11,12,13,14,15,16,17,18,19,20,21;BYMINUTE=0,5,10,15,20,25,30,35,40,45,50,55'
        ,
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Job created by procedure EVENT_MANAGEMENT_ROOT.CREATE_JOB on 20250904071416',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."JOB_MPD_EVENT_QUEUE"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."JOB_MPD_EVENT_QUEUE"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALODB"."JOB_MPD_EVENT_QUEUE"');
end;
/

