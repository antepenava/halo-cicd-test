-- liquibase formatted sql
-- changeset HALODB:1764329179436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_language_code_u.sql:null:771ec86cef366668c6e9d70cfdd3a5a39a63cc9a:create

create index halodb.idx_meddra_history_language_code_u on
    halodb.meddra_history ( upper(language_code) );

