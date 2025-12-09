-- liquibase formatted sql
-- changeset HALODB:1764329190012 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_language_code.sql:null:917064297ac53697b80b7f5e94a7ea9e187833fa:create

create index halodb.idx_meddra_seq_hlt_pref_term_language_code on
    halodb.meddra_seq_hlt_pref_term (
        language_code
    );

