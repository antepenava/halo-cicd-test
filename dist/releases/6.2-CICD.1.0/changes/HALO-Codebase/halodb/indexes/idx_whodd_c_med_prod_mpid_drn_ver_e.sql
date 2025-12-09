-- liquibase formatted sql
-- changeset HALODB:1764329270792 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_mpid_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_mpid_drn_ver_e.sql:null:aa1f42ede0a902c1e979e4fbcd35f4f06127a86e:create

create unique index halodb.idx_whodd_c_med_prod_mpid_drn_ver_e on
    halodb.whodd_c_med_prod (
        med_prod_id,
        drug_record_num,
        whodd_c_version_id,
        entity_id
    );

