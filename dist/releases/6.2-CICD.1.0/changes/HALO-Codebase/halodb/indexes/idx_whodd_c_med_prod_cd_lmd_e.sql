-- liquibase formatted sql
-- changeset HALODB:1764329269023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cd_lmd_e.sql:null:a32ffd9092c97e266d11529110ee4b0a7a31d19f:create

create index halodb.idx_whodd_c_med_prod_cd_lmd_e on
    halodb.whodd_c_med_prod_cd (
        last_modified_date,
        entity_id
    );

