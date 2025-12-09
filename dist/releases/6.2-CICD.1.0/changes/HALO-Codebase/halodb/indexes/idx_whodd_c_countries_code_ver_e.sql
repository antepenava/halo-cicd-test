-- liquibase formatted sql
-- changeset HALODB:1764329262729 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_code_ver_e.sql:null:e21fc90ec0cfeb8a7ddccd1f66e04e6ed94ae1dd:create

create unique index halodb.idx_whodd_c_countries_code_ver_e on
    halodb.whodd_c_countries (
        country_code,
        whodd_c_version_id,
        entity_id
    );

