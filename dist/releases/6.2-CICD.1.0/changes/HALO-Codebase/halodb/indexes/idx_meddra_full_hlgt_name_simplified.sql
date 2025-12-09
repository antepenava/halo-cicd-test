-- liquibase formatted sql
-- changeset HALODB:1764329175650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlgt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlgt_name_simplified.sql:null:cd09055297094f6843e2456b08babf05c510cb45:create

create index halodb.idx_meddra_full_hlgt_name_simplified on
    halodb.meddra_full (
        hlgt_name_simplified
    );

