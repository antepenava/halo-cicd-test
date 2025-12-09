-- liquibase formatted sql
-- changeset HALODB:1764329265409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ingid_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ingid_mpid_ver_e.sql:null:51e1fbce3b87a73f3c76531f0011a493be5c1df2:create

create unique index halodb.idx_whodd_c_ing_ingid_mpid_ver_e on
    halodb.whodd_c_ingredient (
        ingredient_id,
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

