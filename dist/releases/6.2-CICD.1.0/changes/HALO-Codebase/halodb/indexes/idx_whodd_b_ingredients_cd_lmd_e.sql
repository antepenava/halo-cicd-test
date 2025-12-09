-- liquibase formatted sql
-- changeset HALODB:1764329257521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_lmd_e.sql:null:5e27d8186aa4cfe536f4839d821be7591251787a:create

create index halodb.idx_whodd_b_ingredients_cd_lmd_e on
    halodb.whodd_b_ingredients_cd (
        last_modified_date,
        entity_id
    );

