-- liquibase formatted sql
-- changeset HALODB:1764329191877 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_currency_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_currency_u.sql:null:8e06097b684002fe6fc6f15c756698514f7dcc7e:create

create index halodb.idx_meddra_seq_low_level_term_llt_currency_u on
    halodb.meddra_seq_low_level_term ( upper(llt_currency) );

