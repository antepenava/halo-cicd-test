-- liquibase formatted sql
-- changeset HALODB:1764329180628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_mv_lang_hlgt.sql:null:98261ef7dc87375ebc9b55cc330737f4fadc4391:create

create index halodb.idx_meddra_hlgt_hlt_comp_mv_lang_hlgt on
    halodb.meddra_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code
    );

