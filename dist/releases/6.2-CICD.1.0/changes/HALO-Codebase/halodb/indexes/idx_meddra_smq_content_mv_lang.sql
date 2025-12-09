-- liquibase formatted sql
-- changeset HALODB:1764329195532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_mv_lang.sql:null:e8f1ce8aa26f47ab1d28016e9767637bcac84d4f:create

create index halodb.idx_meddra_smq_content_mv_lang on
    halodb.meddra_smq_content (
        meddra_version,
        language_code
    );

