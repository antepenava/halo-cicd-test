-- liquibase formatted sql
-- changeset HALODB:1764329191544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_code.sql:null:b7c736cf1fd1e80830b896c4208956b05d56ca1f:create

create index halodb.idx_meddra_seq_low_level_term_llt_code on
    halodb.meddra_seq_low_level_term (
        llt_code
    );

