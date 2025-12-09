-- liquibase formatted sql
-- changeset HALODB:1764329185621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_hlgt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_hlgt_name.sql:null:d975c1594b7866e41053f5c7cb0445858e0e1fae:create

create index halodb.idx_meddra_seq_hierarchy_hlgt_name on
    halodb.meddra_seq_hierarchy (
        hlgt_name
    );

