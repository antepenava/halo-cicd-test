-- liquibase formatted sql
-- changeset HALODB:1764329176773 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_mv_lang_pt.sql:null:2859926af0ba46663fa7477fbca0137cbe45c397:create

create index halodb.idx_meddra_full_mv_lang_pt on
    halodb.meddra_full (
        meddra_version,
        language_code,
        pt_code
    );

