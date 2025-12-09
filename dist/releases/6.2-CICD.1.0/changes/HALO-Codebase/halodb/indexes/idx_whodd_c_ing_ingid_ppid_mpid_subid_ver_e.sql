-- liquibase formatted sql
-- changeset HALODB:1764329265478 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ingid_ppid_mpid_subid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ingid_ppid_mpid_subid_ver_e.sql:null:7d1f2ceff2cabd8a1959423c587e183ee532906d:create

create unique index halodb.idx_whodd_c_ing_ingid_ppid_mpid_subid_ver_e on
    halodb.whodd_c_ingredient (
        ingredient_id,
        pharm_prod_id,
        med_prod_id,
        substance_id,
        whodd_c_version_id,
        entity_id
    );

