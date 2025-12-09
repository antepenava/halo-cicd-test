-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981657 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_pt_changes.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_pt_changes.sql:null:574a649d99b1bd207b21a4119cb059d820873eb6:create

create or replace force editionable view interface_datamart.vw_meddra_smq_pt_changes (
    category,
    change_type,
    language_code,
    meddra_version,
    prev_category,
    prev_scope,
    prev_smq,
    prev_smq_code,
    prev_status,
    prev_term_level,
    prev_weight,
    scope,
    smq,
    smq_code,
    status,
    term,
    term_code,
    term_level,
    weight,
    meddra_smq_pt_changes_id,
    last_modified_date,
    source_rowid
) as
    select
        src.category,
        src.change_type,
        src.language_code,
        src.meddra_version,
        src.prev_category,
        src.prev_scope,
        src.prev_smq,
        src.prev_smq_code,
        src.prev_status,
        src.prev_term_level,
        src.prev_weight,
        src.scope,
        src.smq,
        src.smq_code,
        src.status,
        src.term,
        src.term_code,
        src.term_level,
        src.weight,
        src.meddra_smq_pt_changes_id,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_pt_changes src;

