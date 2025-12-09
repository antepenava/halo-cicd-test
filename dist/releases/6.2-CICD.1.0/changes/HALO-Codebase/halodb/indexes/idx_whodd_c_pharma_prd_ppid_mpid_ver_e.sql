-- liquibase formatted sql
-- changeset HALODB:1764329272864 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prd_ppid_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prd_ppid_mpid_ver_e.sql:null:50c5b5125a1bd693cff7edc6b56db80dcd4d63a2:create

create unique index halodb.idx_whodd_c_pharma_prd_ppid_mpid_ver_e on
    halodb.whodd_c_pharma_prod (
        pharma_prod_id,
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

