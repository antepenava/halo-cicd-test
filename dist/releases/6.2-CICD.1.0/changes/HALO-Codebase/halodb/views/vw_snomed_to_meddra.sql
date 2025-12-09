-- liquibase formatted sql
-- changeset HALODB:1764329939929 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_snomed_to_meddra.sql
-- sqlcl_snapshot src/database/halodb/views/vw_snomed_to_meddra.sql:null:c6da200da2b0383427e18ce2f723cc90dcadc53c:create

create or replace force editionable view halodb.vw_snomed_to_meddra (
    snomed_to_meddra_id,
    snomed_ct_code,
    snomed_ct_fsn,
    meddra_llt_code,
    meddra_llt_name,
    last_modified_date
) as
    select
        src.snomed_to_meddra_id,
        src.snomed_ct_code,
        src.snomed_ct_fsn,
        src.meddra_llt_code,
        src.meddra_llt_name,
        src.last_modified_date
    from
        halodb.snomed_to_meddra src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

