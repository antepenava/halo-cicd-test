-- liquibase formatted sql
-- changeset HALODB:1764329185554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_hlgt_code.sql:null:fa0760943edec2e1ce6e056bc60d9120e09a2c7e:create

create index halodb.idx_meddra_seq_hierarchy_hlgt_code on
    halodb.meddra_seq_hierarchy (
        hlgt_code
    );

