-- liquibase formatted sql
-- changeset HALODB:1764329263114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_count_ing_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_count_ing_e.sql:null:ecc769c1c8a1be19b22cce0ceee6d6370d7e77b8:create

create index halodb.idx_whodd_c_full_count_ing_e on
    halodb.whodd_c_full (
        count_ing,
        whodd_c_version_id,
        entity_id
    );

