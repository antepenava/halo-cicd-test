-- liquibase formatted sql
-- changeset HALO:1764246105102 stripComments:false  logicalFilePath:HALO-Codebase\halo\jobs\job_refresh_uks.sql
-- sqlcl_snapshot src/database/halo/jobs/job_refresh_uks.sql:null:fee54da23e7ec264cbaf5d11916a1bb790619313:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALO"."JOB_REFRESH_UKS"',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN
    HALO.PKG_DIM_DELTA_REFRESH_OLD_V1.PROC_AGGR_DELTA_REFRESH();
END;',
        start_date          => timestamp '2024-11-12 08:38:45.835471',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=5;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Insert/Updates report data every 6 hours',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_REFRESH_UKS"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALO"."JOB_REFRESH_UKS"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

