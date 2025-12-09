-- liquibase formatted sql
-- changeset HALODB:1764329179714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_mv_lang.sql:null:ca1cec4fde32b00582f220fe2cc1bb4f7c719e6b:create

create index halodb.idx_meddra_history_mv_lang on
    halodb.meddra_history (
        meddra_version,
        language_code
    );

