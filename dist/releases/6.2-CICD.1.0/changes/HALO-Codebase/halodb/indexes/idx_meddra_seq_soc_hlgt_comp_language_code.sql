-- liquibase formatted sql
-- changeset HALODB:1764329193563 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_language_code.sql:null:a802b1bde90a8a504ae70f7c495642356bee05e4:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_language_code on
    halodb.meddra_seq_soc_hlgt_comp (
        language_code
    );

