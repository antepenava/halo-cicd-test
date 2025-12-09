-- liquibase formatted sql
-- changeset HALODB:1764329252654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_translations_l_l_len_phrase.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_translations_l_l_len_phrase.sql:null:28c7c6bd3a764592fb89126ac6812e912d4b80f7:create

create unique index halodb.idx_translations_l_l_len_phrase on
    halodb.translations (
        source_lang,
        target_lang,
        source_phrase_len,
        source_phrase
    );

