-- liquibase formatted sql
-- changeset HALODB:1764329187906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt.sql:null:383fc3eb124952893cf61ecf80f60563294ada6a:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code
    );

