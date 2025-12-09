-- liquibase formatted sql
-- changeset HALODB:1764329194525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_mv_lang.sql:null:de90727271c40d9cd56380da23c04ea4c6117036:create

create index halodb.idx_meddra_seq_soc_term_mv_lang on
    halodb.meddra_seq_soc_term (
        meddra_version,
        language_code
    );

