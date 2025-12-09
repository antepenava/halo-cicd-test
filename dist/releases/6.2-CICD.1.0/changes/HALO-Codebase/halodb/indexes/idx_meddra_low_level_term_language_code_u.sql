-- liquibase formatted sql
-- changeset HALODB:1764329183132 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_language_code_u.sql:null:989a960f4fe9c42907be8bfb844326d65c4247ed:create

create index halodb.idx_meddra_low_level_term_language_code_u on
    halodb.meddra_low_level_term ( upper(language_code) );

