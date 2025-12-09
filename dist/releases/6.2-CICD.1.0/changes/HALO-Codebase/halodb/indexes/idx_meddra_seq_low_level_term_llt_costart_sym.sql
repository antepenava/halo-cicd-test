-- liquibase formatted sql
-- changeset HALODB:1764329191633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_costart_sym.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_costart_sym.sql:null:bf83919187a4cb1a7b80e1cb3797bc59805e896b:create

create index halodb.idx_meddra_seq_low_level_term_llt_costart_sym on
    halodb.meddra_seq_low_level_term (
        llt_costart_sym
    );

