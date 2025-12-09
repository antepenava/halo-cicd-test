-- liquibase formatted sql
-- changeset HALODB:1764329929668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_mfr_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_mfr_ref_fsca.sql:null:dfd8e711a1ec762241b7bcf56c04a868caf5d18f:create

create or replace force editionable view halodb.vw_mir_mfr_ref_fsca (
    mir_mfr_ref_fsca_id,
    mir_admin_info_id,
    mfr_ref_fsca_value,
    last_modified_date
) as
    select
        mir_mfr_ref_fsca_id,
        mir_admin_info_id,
        mfr_ref_fsca_value,
        last_modified_date
    from
        halodb.mir_mfr_ref_fsca src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

