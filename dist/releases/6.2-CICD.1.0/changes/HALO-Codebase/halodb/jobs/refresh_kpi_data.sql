-- liquibase formatted sql
-- changeset HALODB:1764246568369 stripComments:false  logicalFilePath:HALO-Codebase\halodb\jobs\refresh_kpi_data.sql
-- sqlcl_snapshot src/database/halodb/jobs/refresh_kpi_data.sql:null:d2017a2ae8316f639006a9ba5cdc529cb65f1dc2:create

begin
    dbms_scheduler.create_job(
        job_name            => '"HALODB"."REFRESH_KPI_DATA"',
        job_type            => 'STORED_PROCEDURE',
        job_action          => 'HALODB.GOM_REFRESH_MAT_VIEWS',
        start_date          => timestamp '2023-11-20 12:51:42.0',
        repeat_interval     => 'FREQ=MINUTELY;INTERVAL=15',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => null,
        auto_drop           => true,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."REFRESH_KPI_DATA"',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => '"HALODB"."REFRESH_KPI_DATA"',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

