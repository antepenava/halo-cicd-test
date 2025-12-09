-- liquibase formatted sql
-- changeset HALODB:1764329179769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_mv_lang_tc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_mv_lang_tc.sql:null:754e06cb3b9eecabfd519f3abacd284147fab114:create

create index halodb.idx_meddra_history_mv_lang_tc on
    halodb.meddra_history (
        meddra_version,
        language_code,
        term_code
    );

