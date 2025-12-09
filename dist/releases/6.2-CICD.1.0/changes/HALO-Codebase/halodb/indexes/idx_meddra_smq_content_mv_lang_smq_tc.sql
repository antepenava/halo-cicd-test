-- liquibase formatted sql
-- changeset HALODB:1764329195656 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_mv_lang_smq_tc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_mv_lang_smq_tc.sql:null:6132395b5bfaf325982a85bd990978b9151884be:create

create index halodb.idx_meddra_smq_content_mv_lang_smq_tc on
    halodb.meddra_smq_content (
        meddra_version,
        language_code,
        smq_code,
        term_code
    );

