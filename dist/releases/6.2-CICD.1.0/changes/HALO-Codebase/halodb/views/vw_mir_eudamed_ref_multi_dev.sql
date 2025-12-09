-- liquibase formatted sql
-- changeset HALODB:1764329928778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_eudamed_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_eudamed_ref_multi_dev.sql:null:d2a1e330888234b13b6ebdf394ec4c8e95381239:create

create or replace force editionable view halodb.vw_mir_eudamed_ref_multi_dev (
    mir_eudamed_ref_multi_dev_id,
    mir_admin_info_id,
    eudamed_ref_multi_dev_value,
    last_modified_date
) as
    select
        src.mir_eudamed_ref_multi_dev_id,
        src.mir_admin_info_id,
        src.eudamed_ref_multi_dev_value,
        src.last_modified_date
    from
        halodb.mir_eudamed_ref_multi_dev src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

