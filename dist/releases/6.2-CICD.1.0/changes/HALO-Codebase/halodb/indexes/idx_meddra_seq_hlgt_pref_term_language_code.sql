-- liquibase formatted sql
-- changeset HALODB:1764329188416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_language_code.sql:null:b06905bd1b5fb8351067b01aa2dbe7faf4981f9d:create

create index halodb.idx_meddra_seq_hlgt_pref_term_language_code on
    halodb.meddra_seq_hlgt_pref_term (
        language_code
    );

