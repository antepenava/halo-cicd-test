-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961081 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_e2br3_argus_message_queue.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_e2br3_argus_message_queue.sql:null:8005f66f6714f14977dd03c11527c7549233a8c7:create

create or replace force editionable view interface_datamart.vw_gom_e2br3_argus_message_queue (
    error_timestamp,
    json_data,
    last_modified_date,
    source_rowid
) as
    select
        src.error_timestamp,
        src.json_data,
        src.error_timestamp as last_modified_date,
        src.rowid           as source_rowid
    from
        halodb.vw_gom_e2br3_argus_message_queue src;

