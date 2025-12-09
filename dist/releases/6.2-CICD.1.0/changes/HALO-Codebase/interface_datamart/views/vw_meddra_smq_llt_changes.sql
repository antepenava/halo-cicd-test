-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981582 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_llt_changes.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_llt_changes.sql:null:845ebee4ce4b09e89e5cfadb27a6c8f7fa745690:create

create or replace force editionable view interface_datamart.vw_meddra_smq_llt_changes (
    category,
    change_type,
    language_code,
    meddra_version,
    prev_category,
    prev_scope,
    prev_smq,
    prev_smq_code,
    prev_status,
    prev_level,
    prev_weight,
    scope,
    smq,
    smq_code,
    status,
    term,
    term_code,
    "LEVEL",
    weight,
    prev_pt,
    prev_pt_code,
    pt,
    pt_code,
    meddra_smq_llt_changes_id,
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
        src.prev_level,
        src.prev_weight,
        src.scope,
        src.smq,
        src.smq_code,
        src.status,
        src.term,
        src.term_code,
        src."LEVEL",
        src.weight,
        src.prev_pt,
        src.prev_pt_code,
        src.pt,
        src.pt_code,
        src.meddra_smq_llt_changes_id,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_llt_changes src;

