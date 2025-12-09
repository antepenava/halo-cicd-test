-- liquibase formatted sql
-- changeset HALODB:1764329925256 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_llt_changes.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_llt_changes.sql:null:c55c2e40651a6bc3324d2e1a02c57cf78ed87c41:create

create or replace force editionable view halodb.vw_meddra_smq_llt_changes (
    meddra_smq_llt_changes_id,
    change_type,
    term_code,
    term,
    prev_smq_code,
    prev_smq,
    smq_code,
    smq,
    prev_pt_code,
    prev_pt,
    pt_code,
    pt,
    prev_level,
    "LEVEL",
    prev_status,
    status,
    prev_scope,
    scope,
    prev_category,
    category,
    prev_weight,
    weight,
    language_code,
    meddra_version,
    last_modified_date
) as
    select
        src.meddra_smq_llt_changes_id,
        src.change_type,
        src.term_code,
        src.term,
        src.prev_smq_code,
        src.prev_smq,
        src.smq_code,
        src.smq,
        src.prev_pt_code,
        src.prev_pt,
        src.pt_code,
        src.pt,
        src.prev_level,
        src."LEVEL",
        src.prev_status,
        src.status,
        src.prev_scope,
        src.scope,
        src.prev_category,
        src.category,
        src.prev_weight,
        src.weight,
        src.language_code,
        src.meddra_version,
        src.last_modified_date
    from
        halodb.meddra_smq_llt_changes src;

