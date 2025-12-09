-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995142 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_translations.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_translations.sql:null:dc19c398ce06615c166afb7e16587d2d7453778c:create

create or replace force editionable view interface_datamart.vw_translations (
    nullified_date,
    origin,
    source_lang,
    source_phrase,
    source_phrase_esc,
    source_phrase_len,
    target_lang,
    target_phrase,
    usage_count,
    last_modified_date,
    source_rowid
) as
    select
        src.nullified_date,
        src.origin,
        src.source_lang,
        src.source_phrase,
        src.source_phrase_esc,
        src.source_phrase_len,
        src.target_lang,
        src.target_phrase,
        src.usage_count,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_translations src;

