-- liquibase formatted sql
-- changeset HALODB:1764329279354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_version_ver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_version_ver_lang_e.sql:null:c3c2de1a0e25f83476a707f6c69016c378d2d32e:create

create unique index halodb.idx_whodd_c_version_ver_lang_e on
    halodb.whodd_c_version (
        version,
        language_code,
        entity_id
    );

