-- liquibase formatted sql
-- changeset HALODB:1764329273010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_cd_lmd_e.sql:null:cbdcda5bd15e15c5e722a4a7c6f59c6e3f8c9057:create

create index halodb.idx_whodd_c_pharma_prod_cd_lmd_e on
    halodb.whodd_c_pharma_prod_cd (
        last_modified_date,
        entity_id
    );

