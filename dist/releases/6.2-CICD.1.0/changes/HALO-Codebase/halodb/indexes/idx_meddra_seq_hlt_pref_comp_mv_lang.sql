-- liquibase formatted sql
-- changeset HALODB:1764329189324 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_mv_lang.sql:null:923e7cafeeb497f257663e355fa4d847d59c6ebf:create

create index halodb.idx_meddra_seq_hlt_pref_comp_mv_lang on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version,
        language_code
    );

