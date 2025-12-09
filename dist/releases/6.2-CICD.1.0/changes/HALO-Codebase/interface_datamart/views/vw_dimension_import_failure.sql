-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955161 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_dimension_import_failure.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_dimension_import_failure.sql:null:4d57df6f19a6d43f6515a5fc4a2f0921bab4475a:create

create or replace force editionable view interface_datamart.vw_dimension_import_failure (
    event_id,
    prod_id,
    master_id,
    revision,
    db_object,
    err_code,
    err_msg,
    err_time,
    sr_num,
    source_rowid
) as
    select
        src.event_id,
        src.prod_id,
        src.master_id,
        src.revision,
        src.db_object,
        src.err_code,
        src.err_msg,
        src.err_time,
        src.sr_num,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_import_failure src;

