-- liquibase formatted sql
-- changeset HALODB:1764329181067 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_language_code_u.sql:null:e935505b4560e945a56c8b2baf6cde16f3dcc8c6:create

create index halodb.idx_meddra_hlgt_pref_term_language_code_u on
    halodb.meddra_hlgt_pref_term ( upper(language_code) );

