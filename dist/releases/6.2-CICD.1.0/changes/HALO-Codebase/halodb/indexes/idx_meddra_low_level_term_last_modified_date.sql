-- liquibase formatted sql
-- changeset HALODB:1764329183175 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_last_modified_date.sql:null:e9de81711defaf6cf9df4075f7ee45cb75502655:create

create index halodb.idx_meddra_low_level_term_last_modified_date on
    halodb.meddra_low_level_term (
        last_modified_date
    );

