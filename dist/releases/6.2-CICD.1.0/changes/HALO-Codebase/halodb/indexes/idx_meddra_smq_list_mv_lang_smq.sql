-- liquibase formatted sql
-- changeset HALODB:1764329196723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_mv_lang_smq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_mv_lang_smq.sql:null:deb1a1c7073abfcbd1649f8b080267b77e4c567a:create

create index halodb.idx_meddra_smq_list_mv_lang_smq on
    halodb.meddra_smq_list (
        meddra_version,
        language_code,
        smq_code
    );

