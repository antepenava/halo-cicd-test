-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329958863 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_cvw_export_status_queue.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_cvw_export_status_queue.sql:null:1bc08c853c0ee0ece26f7f66843d5d1259ebbeb5:create

create or replace force editionable view interface_datamart.vw_gom_cvw_export_status_queue (
    queue_id,
    master_id,
    revision,
    status,
    last_modified_date,
    source_rowid
) as
    select
        src.queue_id,
        src.master_id,
        src.revision,
        src.status,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_cvw_export_status_queue src;

