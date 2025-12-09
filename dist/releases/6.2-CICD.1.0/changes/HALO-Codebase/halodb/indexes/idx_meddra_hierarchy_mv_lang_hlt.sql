-- liquibase formatted sql
-- changeset HALODB:1764329178499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_mv_lang_hlt.sql:null:8eb9d4c2c97090c65c952f7a5f21fbf7e8062ba9:create

create index halodb.idx_meddra_hierarchy_mv_lang_hlt on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code,
        hlt_code
    );

