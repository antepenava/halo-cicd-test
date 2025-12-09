-- liquibase formatted sql
-- changeset HALODB:1764329188349 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_hlgt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_hlgt_name_u.sql:null:f9a42b15c09f81771c29986f483a98aa0622073f:create

create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_name_u on
    halodb.meddra_seq_hlgt_pref_term ( upper(hlgt_name) );

