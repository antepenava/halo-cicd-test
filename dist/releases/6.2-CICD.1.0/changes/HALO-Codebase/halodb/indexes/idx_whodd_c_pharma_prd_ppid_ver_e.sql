-- liquibase formatted sql
-- changeset HALODB:1764329272914 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prd_ppid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prd_ppid_ver_e.sql:null:84114de4ad69c933455ea543bc4cd3066f7e8099:create

create unique index halodb.idx_whodd_c_pharma_prd_ppid_ver_e on
    halodb.whodd_c_pharma_prod (
        pharma_prod_id,
        whodd_c_version_id,
        entity_id
    );

