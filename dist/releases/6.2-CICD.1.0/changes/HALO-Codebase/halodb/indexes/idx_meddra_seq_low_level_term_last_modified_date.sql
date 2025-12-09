-- liquibase formatted sql
-- changeset HALODB:1764329191364 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_last_modified_date.sql:null:daa11bf6c33d01eb74f5f2b1242a08c0117dbea9:create

create index halodb.idx_meddra_seq_low_level_term_last_modified_date on
    halodb.meddra_seq_low_level_term (
        last_modified_date
    );

