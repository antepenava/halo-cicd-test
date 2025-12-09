-- liquibase formatted sql
-- changeset HALODB:1764329286957 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_version_vernum_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_version_vernum_lang_e.sql:null:37bc854896336fc394f001b92810ac9458caa3f4:create

create unique index halodb.idx_whodd_sdg_version_vernum_lang_e on
    halodb.whodd_sdg_version (
        version_date_number,
        language_code,
        entity_id
    );

