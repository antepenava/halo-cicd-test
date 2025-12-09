-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982259 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_to_snomed.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_to_snomed.sql:null:b5c14ff46cabe15e85e1126a8de8a39a935622e1:create

create or replace force editionable view interface_datamart.vw_meddra_to_snomed (
    meddra_to_snomed_id,
    meddra_llt_code,
    meddra_llt_name,
    snomed_ct_code,
    snomed_ct_fsn,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_to_snomed_id,
        src.meddra_llt_code,
        src.meddra_llt_name,
        src.snomed_ct_code,
        src.snomed_ct_fsn,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_to_snomed src;

