-- liquibase formatted sql
-- changeset HALODB:1764329178565 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_mv_lang_pt.sql:null:4ba00d260d63d62bb0fd90cc5d173d7969fce178:create

create index halodb.idx_meddra_hierarchy_mv_lang_pt on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code,
        pt_code
    );

