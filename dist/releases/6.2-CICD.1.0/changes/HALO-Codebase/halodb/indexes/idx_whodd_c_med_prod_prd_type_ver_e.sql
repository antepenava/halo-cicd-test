-- liquibase formatted sql
-- changeset HALODB:1764329271045 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_prd_type_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_prd_type_ver_e.sql:null:9136eb789f2ccfecd37638e1fbe3b60143049d13:create

create index halodb.idx_whodd_c_med_prod_prd_type_ver_e on
    halodb.whodd_c_med_prod (
        product_type,
        whodd_c_version_id,
        entity_id
    );

