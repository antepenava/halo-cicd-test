-- liquibase formatted sql
-- changeset HALODB:1764329194016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt.sql:null:94d68b2fccfa7ae2c52bf04f67059395077e1e77:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code
    );

