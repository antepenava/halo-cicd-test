-- liquibase formatted sql
-- changeset HALODB:1764329264823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_product_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_product_type_e.sql:null:08893326b7c556473f8fd1abc9270b2c9e12d0d4:create

create index halodb.idx_whodd_c_full_product_type_e on
    halodb.whodd_c_full (
        product_type,
        whodd_c_version_id,
        entity_id
    );

