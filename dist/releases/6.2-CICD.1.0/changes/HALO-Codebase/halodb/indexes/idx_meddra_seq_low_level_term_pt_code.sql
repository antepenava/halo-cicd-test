-- liquibase formatted sql
-- changeset HALODB:1764329192490 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_pt_code.sql:null:7c6a79aeb4f750c8b7bbb88d1565beb96e3bd94e:create

create index halodb.idx_meddra_seq_low_level_term_pt_code on
    halodb.meddra_seq_low_level_term (
        pt_code
    );

