-- liquibase formatted sql
-- changeset HALODB:1764329192620 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_language_code.sql:null:033591c63527703e73ea5472d34a5214875ac48f:create

create index halodb.idx_meddra_seq_pref_term_language_code on
    halodb.meddra_seq_pref_term (
        language_code
    );

