-- liquibase formatted sql
-- changeset HALODB:1764329185689 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_hlgt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_hlgt_name_u.sql:null:e4179f61d207f1ddb25c14618f5d9edde67a6713:create

create index halodb.idx_meddra_seq_hierarchy_hlgt_name_u on
    halodb.meddra_seq_hierarchy ( upper(hlgt_name) );

