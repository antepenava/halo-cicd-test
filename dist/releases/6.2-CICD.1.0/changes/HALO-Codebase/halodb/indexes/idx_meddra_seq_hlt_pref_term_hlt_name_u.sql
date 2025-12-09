-- liquibase formatted sql
-- changeset HALODB:1764329189940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_hlt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_hlt_name_u.sql:null:00192b9b6420c7ced3a4ecac72f38fe51adf07fe:create

create index halodb.idx_meddra_seq_hlt_pref_term_hlt_name_u on
    halodb.meddra_seq_hlt_pref_term ( upper(hlt_name) );

