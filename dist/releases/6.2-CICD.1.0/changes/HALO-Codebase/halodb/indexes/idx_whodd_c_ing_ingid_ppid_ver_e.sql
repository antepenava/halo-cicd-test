-- liquibase formatted sql
-- changeset HALODB:1764329265616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ingid_ppid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ingid_ppid_ver_e.sql:null:272553122a3af9a8eb738c00f90caa717646f779:create

create unique index halodb.idx_whodd_c_ing_ingid_ppid_ver_e on
    halodb.whodd_c_ingredient (
        ingredient_id,
        pharm_prod_id,
        whodd_c_version_id,
        entity_id
    );

