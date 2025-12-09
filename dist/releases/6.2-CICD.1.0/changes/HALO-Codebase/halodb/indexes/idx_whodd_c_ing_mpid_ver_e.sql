-- liquibase formatted sql
-- changeset HALODB:1764329265815 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_mpid_ver_e.sql:null:0c8db374855da2d2aca6be9bb3c5ff97c41d2158:create

create index halodb.idx_whodd_c_ing_mpid_ver_e on
    halodb.whodd_c_ingredient (
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

