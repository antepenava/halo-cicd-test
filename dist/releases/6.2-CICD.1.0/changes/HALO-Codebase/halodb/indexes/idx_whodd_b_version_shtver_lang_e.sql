-- liquibase formatted sql
-- changeset HALODB:1764329261434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_version_shtver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_version_shtver_lang_e.sql:null:ff8dc11b940c25fbcb876d66ef17fbcfeb3c43ba:create

create unique index halodb.idx_whodd_b_version_shtver_lang_e on
    halodb.whodd_b_version (
        short_version,
        language_code,
        entity_id
    );

