-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329965628 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_linked_records.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_linked_records.sql:null:0d464b5f9bafa85d1fe16bdf683696cfd9e5c655:create

create or replace force editionable view interface_datamart.vw_gom_process_master_linked_records (
    gom_process_master_linked_records_id,
    linked_master_id,
    link_type_id,
    master_id,
    revision,
    reason,
    linked_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_process_master_linked_records_id,
        src.linked_master_id,
        src.link_type_id,
        src.master_id,
        src.revision,
        src.reason,
        src.linked_revision,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_master_linked_records src;

