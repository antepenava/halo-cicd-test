-- liquibase formatted sql
-- changeset HALODB:1764329186025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_language_code_u.sql:null:d41706096d5ddecf7a4c627caac0a1729b6563cd:create

create index halodb.idx_meddra_seq_hierarchy_language_code_u on
    halodb.meddra_seq_hierarchy ( upper(language_code) );

