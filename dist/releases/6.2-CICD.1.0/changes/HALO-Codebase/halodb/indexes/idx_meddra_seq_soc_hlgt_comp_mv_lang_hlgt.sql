-- liquibase formatted sql
-- changeset HALODB:1764329193877 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_mv_lang_hlgt.sql:null:c9ef9907cc2290c795d4f8f4cb75e4bda60192d5:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang_hlgt on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code,
        hlgt_code
    );

