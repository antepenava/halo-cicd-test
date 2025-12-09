-- liquibase formatted sql
-- changeset HALODB:1764329193945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_mv_lang_soc.sql:null:3a00780e4e77c7e9ed7ed6c28aea2a82e115c29a:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang_soc on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code
    );

