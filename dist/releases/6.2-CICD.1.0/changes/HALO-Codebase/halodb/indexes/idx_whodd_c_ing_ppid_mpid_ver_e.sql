-- liquibase formatted sql
-- changeset HALODB:1764329266016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ppid_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ppid_mpid_ver_e.sql:null:f7554b099c530e7ea4e33687e184df1c129fa911:create

create index halodb.idx_whodd_c_ing_ppid_mpid_ver_e on
    halodb.whodd_c_ingredient (
        pharm_prod_id,
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

