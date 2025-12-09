-- liquibase formatted sql
-- changeset HALODB:1764329186297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_mv_lang.sql:null:cba8da082087dcc99a300d90263fe7089697317c:create

create index halodb.idx_meddra_seq_hierarchy_mv_lang on
    halodb.meddra_seq_hierarchy (
        meddra_version,
        language_code
    );

