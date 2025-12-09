-- liquibase formatted sql
-- changeset HALODB:1764329188485 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_language_code_u.sql:null:ad32d60737894c1e705426a08b35141e9313c167:create

create index halodb.idx_meddra_seq_hlgt_pref_term_language_code_u on
    halodb.meddra_seq_hlgt_pref_term ( upper(language_code) );

