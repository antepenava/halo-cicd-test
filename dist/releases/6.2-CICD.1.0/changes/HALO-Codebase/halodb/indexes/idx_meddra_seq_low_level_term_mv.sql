-- liquibase formatted sql
-- changeset HALODB:1764329192163 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_mv.sql:null:3590c10abbe9733725fa5493e7c24f686c2c5628:create

create index halodb.idx_meddra_seq_low_level_term_mv on
    halodb.meddra_seq_low_level_term (
        meddra_version
    );

