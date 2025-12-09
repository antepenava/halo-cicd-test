-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994689 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_snomed_to_meddra.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_snomed_to_meddra.sql:null:6cea53e7099844aef900add1e05585cea945b604:create

create or replace force editionable view interface_datamart.vw_snomed_to_meddra (
    snomed_to_meddra_id,
    snomed_ct_code,
    snomed_ct_fsn,
    meddra_llt_code,
    meddra_llt_name,
    last_modified_date,
    source_rowid
) as
    select
        src.snomed_to_meddra_id,
        src.snomed_ct_code,
        src.snomed_ct_fsn,
        src.meddra_llt_code,
        src.meddra_llt_name,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_snomed_to_meddra src;

