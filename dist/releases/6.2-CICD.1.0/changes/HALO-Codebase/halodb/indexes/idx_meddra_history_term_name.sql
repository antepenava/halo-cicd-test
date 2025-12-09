-- liquibase formatted sql
-- changeset HALODB:1764329180054 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_name.sql:null:9eaadb3260449a01a7ad893141b3a5b59479003e:create

create index halodb.idx_meddra_history_term_name on
    halodb.meddra_history (
        term_name
    );

