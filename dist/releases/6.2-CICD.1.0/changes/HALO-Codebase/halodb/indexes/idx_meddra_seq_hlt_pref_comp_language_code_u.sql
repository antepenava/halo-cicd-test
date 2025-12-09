-- liquibase formatted sql
-- changeset HALODB:1764329189123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_language_code_u.sql:null:45755e8e437d35f8fde675a9df9a8909cdcf0350:create

create index halodb.idx_meddra_seq_hlt_pref_comp_language_code_u on
    halodb.meddra_seq_hlt_pref_comp ( upper(language_code) );

