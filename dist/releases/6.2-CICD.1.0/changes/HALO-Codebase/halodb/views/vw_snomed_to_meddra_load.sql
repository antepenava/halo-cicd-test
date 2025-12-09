-- liquibase formatted sql
-- changeset HALODB:1764329939997 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_snomed_to_meddra_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_snomed_to_meddra_load.sql:null:81ccc29f12b3be52d320f41b8ec1fe38fce535c0:create

create or replace force editionable view halodb.vw_snomed_to_meddra_load (
    snomed_ct_code,
    snomed_ct_fsn,
    meddra_llt_code,
    meddra_llt_name,
    last_modified_date
) as
    select
        src.snomed_ct_code,
        src.snomed_ct_fsn,
        src.meddra_llt_code,
        src.meddra_llt_name,
        src.last_modified_date
    from
        halodb.snomed_to_meddra_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

