-- liquibase formatted sql
-- changeset HALODB:1764329257462 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_id_pk.sql:null:d02aeea4f05da9027c359ed45d75aa7bd3fe75dc:create

create unique index halodb.idx_whodd_b_ingredients_cd_id_pk on
    halodb.whodd_b_ingredients_cd (
        whodd_b_ingredients_cd_id
    );

