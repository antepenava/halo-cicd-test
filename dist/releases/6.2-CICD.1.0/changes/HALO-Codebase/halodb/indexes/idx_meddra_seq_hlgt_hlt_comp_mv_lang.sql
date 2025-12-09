-- liquibase formatted sql
-- changeset HALODB:1764329187836 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_mv_lang.sql:null:dabbd13782ee95695d0aca1008ac0e42cbe499e2:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code
    );

