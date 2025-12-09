-- liquibase formatted sql
-- changeset HALODB:1764329930502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_pmcfpmpf_id.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_pmcfpmpf_id.sql:null:0957b661435b4798db42f1d06d8a893812563885:create

create or replace force editionable view halodb.vw_mir_pmcfpmpf_id (
    mir_pmcfpmpf_id_id,
    mir_admin_info_id,
    pmcfpmpfid_value,
    last_modified_date
) as
    select
        src.mir_pmcfpmpf_id_id,
        src.mir_admin_info_id,
        src.pmcfpmpfid_value,
        src.last_modified_date
    from
        halodb.mir_pmcfpmpf_id src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

