-- liquibase formatted sql
-- changeset HALO:1764246105162 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\literature_search_get_results.sql
-- sqlcl_snapshot src/database/halo/jobs/literature_search_get_results.sql:null:addfd6dd9a63515068ecf214aaa01921f326d869:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."LITERATURE_SEARCH_GET_RESULTS"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALO.HALO_BACKEND_JOBS_MT.GOM_LIT_SEARCH_GET_RESULTS_MT',
        start_date          => timestamp '2018-10-03 21:48:09.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=2',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Get literature search results',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."LITERATURE_SEARCH_GET_RESULTS"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."LITERATURE_SEARCH_GET_RESULTS"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."LITERATURE_SEARCH_GET_RESULTS"');
end;
/

