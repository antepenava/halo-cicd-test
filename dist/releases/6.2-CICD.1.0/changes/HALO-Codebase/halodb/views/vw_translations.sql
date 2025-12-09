-- liquibase formatted sql
-- changeset HALODB:1764329941945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_translations.sql
-- sqlcl_snapshot src/database/halodb/views/vw_translations.sql:null:0c6f1e780ee485855206a7715f569be6dc69e5a7:create

create or replace force editionable view halodb.vw_translations (
    translations_id,
    source_phrase,
    source_phrase_esc,
    source_phrase_len,
    source_lang,
    target_phrase,
    target_lang,
    usage_count,
    origin,
    nullified_date,
    last_modified_date,
    entity_id
) as
    select
        src.translations_id,
        src.source_phrase,
        src.source_phrase_esc,
        src.source_phrase_len,
        src.source_lang,
        src.target_phrase,
        src.target_lang,
        src.usage_count,
        src.origin,
        src.nullified_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.translations src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        and nullified_date is null;

