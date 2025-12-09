-- liquibase formatted sql
-- changeset HALODB:1764329926148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_to_snomed_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_to_snomed_load.sql:null:5f87afa73280f5d980bc2279a0e6535e8e5f80e5:create

create or replace force editionable view halodb.vw_meddra_to_snomed_load (
    meddra_llt_code,
    meddra_llt_name,
    snomed_ct_code,
    snomed_ct_fsn,
    last_modified_date,
    entity_id
) as
    select
        meddra_llt_code,
        meddra_llt_name,
        snomed_ct_code,
        snomed_ct_fsn,
        last_modified_date,
        entity_id
    from
        halodb.meddra_to_snomed_load src
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

