-- liquibase formatted sql
-- changeset HALODB:1764329189811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_hlt_code.sql:null:d440b4a8980c8dfae3a2330c4e7b646b52f1bf6a:create

create index halodb.idx_meddra_seq_hlt_pref_term_hlt_code on
    halodb.meddra_seq_hlt_pref_term (
        hlt_code
    );

