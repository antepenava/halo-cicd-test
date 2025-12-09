-- liquibase formatted sql
-- changeset HALODB:1764329264050 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_ingredient_names_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_ingredient_names_e.sql:null:fb34c353d589fcfd2862cba02e62c9cb0e3e7172:create

create index halodb.idx_whodd_c_full_ingredient_names_e on
    halodb.whodd_c_full (
        ingredient_names,
        whodd_c_version_id,
        entity_id
    );

