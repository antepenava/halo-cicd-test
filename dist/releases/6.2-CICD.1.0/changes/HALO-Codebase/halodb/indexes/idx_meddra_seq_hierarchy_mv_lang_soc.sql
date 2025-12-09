-- liquibase formatted sql
-- changeset HALODB:1764329186567 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_mv_lang_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_mv_lang_soc.sql:null:b5964b510d13029c8b5153b4fa8436cc25749a4f:create

create index halodb.idx_meddra_seq_hierarchy_mv_lang_soc on
    halodb.meddra_seq_hierarchy (
        meddra_version,
        language_code,
        soc_code
    );

