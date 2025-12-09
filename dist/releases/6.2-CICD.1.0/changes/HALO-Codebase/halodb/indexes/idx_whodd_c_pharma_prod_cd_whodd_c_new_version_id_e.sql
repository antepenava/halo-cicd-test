-- liquibase formatted sql
-- changeset HALODB:1764329273187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_cd_whodd_c_new_version_id_e.sql:null:7c344a7f8f69822b2ed7b32e007d0d89c286bd1f:create

create index halodb.idx_whodd_c_pharma_prod_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_pharma_prod_cd (
        whodd_c_new_version_id,
        entity_id
    );

