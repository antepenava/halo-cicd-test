-- liquibase formatted sql
-- changeset HALODB:1764329257247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ing_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ing_lmd_e.sql:null:2a58b632d8d07fe837d7621708c75466fd5527dd:create

create index halodb.idx_whodd_b_ing_lmd_e on
    halodb.whodd_b_ingredients (
        last_modified_date,
        entity_id
    );

