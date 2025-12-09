-- liquibase formatted sql
-- changeset HALODB:1764329922897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_history.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_history.sql:null:77251f50066edccc168352e7c6727bf195a5763c:create

create or replace force editionable view halodb.vw_meddra_history (
    meddra_history_id,
    meddra_version,
    language_code,
    term_code,
    term_name,
    term_addition_version,
    term_type,
    llt_currency,
    action,
    comment_history,
    last_modified_date
) as
    select
        src.meddra_history_id,
        src.meddra_version,
        src.language_code,
        src.term_code,
        src.term_name,
        src.term_addition_version,
        src.term_type,
        src.llt_currency,
        src.action,
        src.comment_history,
        src.last_modified_date
    from
        halodb.meddra_history src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

