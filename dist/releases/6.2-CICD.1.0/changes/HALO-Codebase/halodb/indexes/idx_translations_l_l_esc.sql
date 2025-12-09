-- liquibase formatted sql
-- changeset HALODB:1764329252582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_translations_l_l_esc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_translations_l_l_esc.sql:null:677c3f7775c702f3f2f9de52bf4375cc76120966:create

create unique index halodb.idx_translations_l_l_esc on
    halodb.translations (
        source_lang,
        target_lang,
        source_phrase_esc
    );

