-- liquibase formatted sql
-- changeset HALODB:1764329261560 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_version_vernum_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_version_vernum_lang_e.sql:null:8d22c3fc30a4e7ff0ac2e730cae82a9ff277b16f:create

create unique index halodb.idx_whodd_b_version_vernum_lang_e on
    halodb.whodd_b_version (
        version_date_number,
        language_code,
        entity_id
    );

