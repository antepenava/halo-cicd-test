-- liquibase formatted sql
-- changeset HALODB:1764329191204 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_language_code.sql:null:88e047d3230aeff701537efe8c5315a07268f793:create

create index halodb.idx_meddra_seq_low_level_term_language_code on
    halodb.meddra_seq_low_level_term (
        language_code
    );

