-- liquibase formatted sql
-- changeset HALO:1764246104460 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_dim_delta_refresh.sql
-- sqlcl_snapshot src/database/halo/jobs/job_dim_delta_refresh.sql:null:37fbdc7a2ef71df83da6fe580170c0389443810e:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_DIM_DELTA_REFRESH"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN
                   HALO.PKG_DIM_DELTA_REFRESH.PROC_AGGR_DELTA_REFRESH();
                   END;',
        start_date          => timestamp '2025-08-08 11:00:51.073144',
        repeat_interval     => 'FREQ=HOURLY;INTERVAL=1;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 6 hours',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_DIM_DELTA_REFRESH"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_DIM_DELTA_REFRESH"',
        attribute => 'job_priority',
        value     => 3
    );

    dbms_scheduler.enable('"HALO"."JOB_DIM_DELTA_REFRESH"');
end;
/

