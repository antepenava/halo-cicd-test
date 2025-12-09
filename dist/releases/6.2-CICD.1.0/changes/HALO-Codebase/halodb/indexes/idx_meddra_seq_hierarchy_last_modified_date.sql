-- liquibase formatted sql
-- changeset HALODB:1764329186088 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_last_modified_date.sql:null:4769428a16a92637bc37cd239057a6fac5e30bd0:create

create index halodb.idx_meddra_seq_hierarchy_last_modified_date on
    halodb.meddra_seq_hierarchy (
        last_modified_date
    );

