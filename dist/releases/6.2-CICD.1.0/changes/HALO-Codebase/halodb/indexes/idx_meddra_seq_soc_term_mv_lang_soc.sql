-- liquibase formatted sql
-- changeset HALODB:1764329194589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_mv_lang_soc.sql:null:cc700c586feaf3c27256029bc8dfe381db6bc7aa:create

create index halodb.idx_meddra_seq_soc_term_mv_lang_soc on
    halodb.meddra_seq_soc_term (
        meddra_version,
        language_code,
        soc_code
    );

