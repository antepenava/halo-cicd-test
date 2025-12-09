-- liquibase formatted sql
-- changeset HALODB:1764329924946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_content.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_content.sql:null:5fb6246dc233ae5f7bfb6972a3b562f907d1cc6b:create

create or replace force editionable view halodb.vw_meddra_smq_content (
    meddra_smq_content_id,
    meddra_version,
    language_code,
    smq_code,
    term_code,
    term_level,
    term_scope,
    term_category,
    term_weight,
    term_status,
    term_addition_version,
    term_last_modified_version,
    comment_smq_content,
    last_modified_date
) as
    select
        src.meddra_smq_content_id,
        src.meddra_version,
        src.language_code,
        src.smq_code,
        src.term_code,
        src.term_level,
        src.term_scope,
        src.term_category,
        src.term_weight,
        src.term_status,
        src.term_addition_version,
        src.term_last_modified_version,
        src.comment_smq_content,
        src.last_modified_date
    from
        halodb.meddra_smq_content src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

