-- liquibase formatted sql
-- changeset HALODB:1764329272772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prd_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prd_mpid_ver_e.sql:null:39457658a32ae7d9ea2f9daf2da172748de0ab5c:create

create index halodb.idx_whodd_c_pharma_prd_mpid_ver_e on
    halodb.whodd_c_pharma_prod (
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

