-- liquibase formatted sql
-- changeset HALODB:1764329194338 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_language_code_u.sql:null:9c7123505e65646c008750266f4ae9770c29a034:create

create index halodb.idx_meddra_seq_soc_term_language_code_u on
    halodb.meddra_seq_soc_term ( upper(language_code) );

