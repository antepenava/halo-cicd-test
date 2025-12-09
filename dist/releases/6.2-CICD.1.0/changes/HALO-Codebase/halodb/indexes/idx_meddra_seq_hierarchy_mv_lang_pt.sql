-- liquibase formatted sql
-- changeset HALODB:1764329186498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_mv_lang_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_mv_lang_pt.sql:null:339464dad1cce6d79c5b4a44b854b5fed02e951e:create

create index halodb.idx_meddra_seq_hierarchy_mv_lang_pt on
    halodb.meddra_seq_hierarchy (
        meddra_version,
        language_code,
        pt_code
    );

