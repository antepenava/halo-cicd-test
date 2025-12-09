-- liquibase formatted sql
-- changeset HALODB:1764329183562 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_mv_lang.sql:null:f0a74771f6656a40c7ee220d776ad74d06d5ae3d:create

create index halodb.idx_meddra_low_level_term_mv_lang on
    halodb.meddra_low_level_term (
        meddra_version,
        language_code
    );

