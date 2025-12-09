-- liquibase formatted sql
-- changeset HALODB:1764329885039 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/views/vw_device_case_cleanup_list.sql:null:a0778091eb03dd49d7e9371df56c7e3684b75d94:create

create or replace force editionable view halodb.vw_device_case_cleanup_list (
    master_id,
    version
) as
    select
        master_id,
        version
    from
        halodb.device_case_cleanup_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

