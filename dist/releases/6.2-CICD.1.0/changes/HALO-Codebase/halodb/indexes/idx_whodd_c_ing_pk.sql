-- liquibase formatted sql
-- changeset HALODB:1764329265881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_pk.sql:null:95f020af7378238aba39596820979a10cac71014:create

create unique index halodb.idx_whodd_c_ing_pk on
    halodb.whodd_c_ingredient (
        whodd_c_ingredient_id
    );

