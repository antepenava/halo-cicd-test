-- liquibase formatted sql
-- changeset HALODB:1764329178689 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_mv_lang_soc.sql:null:486f6c2eea9e87aabfff8e173e4780a0d2a9036e:create

create index halodb.idx_meddra_hierarchy_mv_lang_soc on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code,
        soc_code
    );

