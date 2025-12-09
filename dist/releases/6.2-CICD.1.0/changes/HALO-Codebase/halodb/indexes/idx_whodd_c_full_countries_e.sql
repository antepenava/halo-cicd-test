-- liquibase formatted sql
-- changeset HALODB:1764329263180 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_countries_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_countries_e.sql:null:afd510ba95a9e74d9d14d7a6213d445b5eabe458:create

create index halodb.idx_whodd_c_full_countries_e on
    halodb.whodd_c_full (
        countries,
        whodd_c_version_id,
        entity_id
    );

