-- liquibase formatted sql
-- changeset HALODB:1764329181317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_mv_lang_hlgt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_mv_lang_hlgt_e.sql:null:28e8fc939b3ef6fed71ecd8c28450509c8ac02f0:create

create unique index halodb.idx_meddra_hlgt_pref_term_mv_lang_hlgt_e on
    halodb.meddra_hlgt_pref_term (
        meddra_version,
        language_code,
        hlgt_code,
        entity_id
    );

