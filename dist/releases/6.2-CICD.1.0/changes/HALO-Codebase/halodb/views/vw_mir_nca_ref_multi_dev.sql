-- liquibase formatted sql
-- changeset HALODB:1764329930075 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_nca_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_nca_ref_multi_dev.sql:null:716846a2a7f5970e9e49bd26f8d875e6dd35eff4:create

create or replace force editionable view halodb.vw_mir_nca_ref_multi_dev (
    mir_nca_ref_multi_dev_id,
    mir_admin_info_id,
    nca_ref_multi_dev_value,
    last_modified_date
) as
    select
        src.mir_nca_ref_multi_dev_id,
        src.mir_admin_info_id,
        src.nca_ref_multi_dev_value,
        src.last_modified_date
    from
        halodb.mir_nca_ref_multi_dev src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

