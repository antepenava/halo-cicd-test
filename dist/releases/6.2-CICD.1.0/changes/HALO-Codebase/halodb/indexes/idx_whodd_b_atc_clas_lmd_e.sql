-- liquibase formatted sql
-- changeset HALODB:1764329253523 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_lmd_e.sql:null:d54835eeb6f604202b24fbf0ed6875ce3d25d2d9:create

create index halodb.idx_whodd_b_atc_clas_lmd_e on
    halodb.whodd_b_atc_classification (
        last_modified_date,
        entity_id
    );

