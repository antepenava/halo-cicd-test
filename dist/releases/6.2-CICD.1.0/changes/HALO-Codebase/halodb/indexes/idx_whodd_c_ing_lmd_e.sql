-- liquibase formatted sql
-- changeset HALODB:1764329265750 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_lmd_e.sql:null:b0ede2d36a7536708dff2c322730c1a47d34da82:create

create index halodb.idx_whodd_c_ing_lmd_e on
    halodb.whodd_c_ingredient (
        last_modified_date,
        entity_id
    );

