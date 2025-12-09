-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968564 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_textract_queue.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_textract_queue.sql:null:08c94eee5337ed369821d71ada645a349759e137:create

create or replace force editionable view interface_datamart.vw_gom_textract_queue (
    gom_textract_queue_id,
    master_id,
    created,
    completed,
    ws_response,
    object_store_ref_key,
    source_rowid
) as
    select
        src.jobid as gom_textract_queue_id,
        src.master_id,
        src.created,
        src.completed,
        src.ws_response,
        src.object_store_ref_key,
        src.rowid as source_rowid
    from
        halodb.vw_gom_textract_queue src;

