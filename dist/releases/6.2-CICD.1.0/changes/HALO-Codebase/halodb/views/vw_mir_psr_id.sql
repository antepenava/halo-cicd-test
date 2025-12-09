-- liquibase formatted sql
-- changeset HALODB:1764329930796 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_psr_id.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_psr_id.sql:null:780c5abd33dec3070ca14990077b4987c1ee2db9:create

create or replace force editionable view halodb.vw_mir_psr_id (
    mir_psr_id_id,
    mir_admin_info_id,
    psrid_value,
    last_modified_date
) as
    select
        src.mir_psr_id_id,
        src.mir_admin_info_id,
        src.psrid_value,
        src.last_modified_date
    from
        halodb.mir_psr_id src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

