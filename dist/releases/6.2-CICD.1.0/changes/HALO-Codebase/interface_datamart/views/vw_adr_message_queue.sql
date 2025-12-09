-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951005 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_message_queue.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_message_queue.sql:null:4a35c00446c560e2535487b9eb811fe49829fd5a:create

create or replace force editionable view interface_datamart.vw_adr_message_queue (
    error_timestamp,
    json_data,
    source_rowid
) as
    select
        src.error_timestamp,
        src.json_data,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_icsr_message_queue src;

