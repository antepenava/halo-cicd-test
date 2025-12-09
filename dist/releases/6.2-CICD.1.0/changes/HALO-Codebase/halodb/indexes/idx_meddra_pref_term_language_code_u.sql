-- liquibase formatted sql
-- changeset HALODB:1764329183920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_language_code_u.sql:null:3aaacedf00c7ac9b72716959a2910567e1c19983:create

create index halodb.idx_meddra_pref_term_language_code_u on
    halodb.meddra_pref_term ( upper(language_code) );

