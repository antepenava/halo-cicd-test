-- liquibase formatted sql
-- changeset HALODB:1764329904610 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_linked_records.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_linked_records.sql:null:38f114d2842fe0241f6546c07c3bf9a09b778c6b:create

create or replace force editionable view halodb.vw_gom_process_master_linked_records (
    id,
    master_id,
    linked_master_id,
    link_type_id,
    reason,
    revision,
    linked_revision,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.linked_master_id,
        src.link_type_id,
        src.reason,
        src.revision,
        src.linked_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_process_master_linked_records src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

