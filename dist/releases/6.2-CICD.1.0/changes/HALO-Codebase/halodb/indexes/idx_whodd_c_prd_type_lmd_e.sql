-- liquibase formatted sql
-- changeset HALODB:1764329273756 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prd_type_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prd_type_lmd_e.sql:null:5618b8f8822d509562a5272ad1d22b6b1e812a6b:create

create index halodb.idx_whodd_c_prd_type_lmd_e on
    halodb.whodd_c_prod_type (
        last_modified_date,
        entity_id
    );

