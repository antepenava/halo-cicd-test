-- liquibase formatted sql
-- changeset HALODB:1764329198824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_mv_lang_soc.sql:null:70096e433635b46f97949e2bb338dc069a0e9f40:create

create index halodb.idx_meddra_soc_term_mv_lang_soc on
    halodb.meddra_soc_term (
        meddra_version,
        language_code,
        soc_code
    );

