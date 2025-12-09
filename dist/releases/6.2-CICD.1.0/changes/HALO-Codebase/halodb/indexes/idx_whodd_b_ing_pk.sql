-- liquibase formatted sql
-- changeset HALODB:1764329257294 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ing_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ing_pk.sql:null:4b3404a870f2a24f5b9f450cda86f627a8ab13e2:create

create unique index halodb.idx_whodd_b_ing_pk on
    halodb.whodd_b_ingredients (
        whodd_b_ingredients_id
    );

