-- liquibase formatted sql
-- changeset HALODB:1764329176138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_last_modified_date.sql:null:46b015e4ece04ed2944efe5cc2c8063e3b921122:create

create index halodb.idx_meddra_full_last_modified_date on
    halodb.meddra_full (
        last_modified_date
    );

