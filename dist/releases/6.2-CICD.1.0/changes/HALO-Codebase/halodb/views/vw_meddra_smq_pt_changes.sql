-- liquibase formatted sql
-- changeset HALODB:1764329925345 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_pt_changes.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_pt_changes.sql:null:da84baf212ee1e1c6d86da3ed8c4f8ec8bb0f85d:create

create or replace force editionable view halodb.vw_meddra_smq_pt_changes (
    meddra_smq_pt_changes_id,
    change_type,
    term_code,
    term,
    prev_smq_code,
    prev_smq,
    smq_code,
    smq,
    prev_term_level,
    term_level,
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
        src.meddra_smq_pt_changes_id,
        src.change_type,
        src.term_code,
        src.term,
        src.prev_smq_code,
        src.prev_smq,
        src.smq_code,
        src.smq,
        src.prev_term_level,
        src.term_level,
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
        meddra_smq_pt_changes src;

