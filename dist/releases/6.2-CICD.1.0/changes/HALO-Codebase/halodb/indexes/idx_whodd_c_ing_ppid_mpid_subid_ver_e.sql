-- liquibase formatted sql
-- changeset HALODB:1764329265943 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ppid_mpid_subid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ppid_mpid_subid_ver_e.sql:null:5c22c3d33866c197452386b12cbf6b3cec22bf8c:create

create index halodb.idx_whodd_c_ing_ppid_mpid_subid_ver_e on
    halodb.whodd_c_ingredient (
        pharm_prod_id,
        med_prod_id,
        substance_id,
        whodd_c_version_id,
        entity_id
    );

