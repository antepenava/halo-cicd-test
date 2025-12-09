-- liquibase formatted sql
-- changeset HALODB:1764329891757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_device_case_cleanup_list.sql:null:e08af9a80c47dab4f249ef6423f626ef7b6ffbe1:create

create or replace force editionable view halodb.vw_gom_device_case_cleanup_list (
    gom_device_case_cleanup_list_id,
    master_id,
    revision,
    entity_id
) as
    select
        src.gom_device_case_cleanup_list_id,
        src.master_id,
        src.revision,
        src.entity_id
    from
        halodb.gom_device_case_cleanup_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

