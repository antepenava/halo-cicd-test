-- liquibase formatted sql
-- changeset HALODB:1764329265545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ingid_ppid_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ingid_ppid_mpid_ver_e.sql:null:0c26e274ac8a5c1c9484f318fee077eccc7df38a:create

create unique index halodb.idx_whodd_c_ing_ingid_ppid_mpid_ver_e on
    halodb.whodd_c_ingredient (
        ingredient_id,
        pharm_prod_id,
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

