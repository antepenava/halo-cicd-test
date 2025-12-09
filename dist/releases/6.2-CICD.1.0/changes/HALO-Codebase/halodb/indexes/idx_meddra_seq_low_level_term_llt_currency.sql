-- liquibase formatted sql
-- changeset HALODB:1764329191802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_currency.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_currency.sql:null:3b48e4ee0b3015f224baeaa231943f47e54959f6:create

create index halodb.idx_meddra_seq_low_level_term_llt_currency on
    halodb.meddra_seq_low_level_term (
        llt_currency
    );

