-- liquibase formatted sql
-- changeset HALODB:1764329193807 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_mv_lang.sql:null:7835cb3f6084115bfeccd920c3449e4c638c90b5:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code
    );

