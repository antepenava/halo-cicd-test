-- liquibase formatted sql
-- changeset HALODB:1764329191451 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_action_code.sql:null:4d456538170fa6b3c5846e23cb77ef4420426c89:create

create index halodb.idx_meddra_seq_low_level_term_llt_action_code on
    halodb.meddra_seq_low_level_term (
        llt_action_code
    );

