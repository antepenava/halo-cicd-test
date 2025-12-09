-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994387 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_sdb_icsr_data.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_sdb_icsr_data.sql:null:1dfafb99ff9e33c83f06e4053ca5286a8ec3a4d6:create

create or replace force editionable view interface_datamart.vw_sdb_icsr_data (
    id,
    process_record_id,
    sdbstate,
    sdbcasenum,
    processed,
    process_record_revision,
    sdbreporttype,
    safetydate,
    country,
    study,
    source_rowid
) as
    select
        src.id,
        src.process_record_id,
        src.sdbstate,
        src.sdbcasenum,
        src.processed,
        src.process_record_revision,
        src.sdbreporttype,
        src.safetydate,
        src.country,
        src.study,
        src.rowid as source_rowid
    from
        halodb.vw_sdb_icsr_data src;

