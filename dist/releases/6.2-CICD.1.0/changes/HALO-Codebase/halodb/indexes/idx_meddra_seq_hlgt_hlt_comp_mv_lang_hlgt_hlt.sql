-- liquibase formatted sql
-- changeset HALODB:1764329187963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt.sql:null:ccad86188c84733c8dddf0449078999b957e7108:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code,
        hlt_code
    );

