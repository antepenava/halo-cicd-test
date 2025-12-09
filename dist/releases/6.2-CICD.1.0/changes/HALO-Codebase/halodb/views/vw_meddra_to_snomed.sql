-- liquibase formatted sql
-- changeset HALODB:1764329926083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_to_snomed.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_to_snomed.sql:null:ed6a375db0561adf4b35856c3951284f7d269b20:create

create or replace force editionable view halodb.vw_meddra_to_snomed (
    meddra_to_snomed_id,
    meddra_llt_code,
    meddra_llt_name,
    snomed_ct_code,
    snomed_ct_fsn,
    last_modified_date
) as
    select
        src.meddra_to_snomed_id,
        src.meddra_llt_code,
        src.meddra_llt_name,
        src.snomed_ct_code,
        src.snomed_ct_fsn,
        src.last_modified_date
    from
        halodb.meddra_to_snomed src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

