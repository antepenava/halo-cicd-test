-- liquibase formatted sql
-- changeset HALODB:1764329179882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_addition_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_addition_version.sql:null:2ce8bc00945e41141f3ed365ee3b7b878967a086:create

create index halodb.idx_meddra_history_term_addition_version on
    halodb.meddra_history (
        term_addition_version
    );

