-- liquibase formatted sql
-- changeset HALODB:1764329929945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_nca_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_nca_ref_fsca.sql:null:2d926f6ac1da655af4180805dd7e7a01556402ea:create

create or replace force editionable view halodb.vw_mir_nca_ref_fsca (
    mir_nca_ref_fsca_id,
    mir_admin_info_id,
    nca_ref_fsca_value,
    last_modified_date
) as
    select
        src.mir_nca_ref_fsca_id,
        src.mir_admin_info_id,
        src.nca_ref_fsca_value,
        src.last_modified_date
    from
        halodb.mir_nca_ref_fsca src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

