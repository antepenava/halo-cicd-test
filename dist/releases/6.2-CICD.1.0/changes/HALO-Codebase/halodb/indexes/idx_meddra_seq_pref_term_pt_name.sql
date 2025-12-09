-- liquibase formatted sql
-- changeset HALODB:1764329193318 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_pt_name.sql:null:c3a7450e582b14a58cc003ff5e3e3a905c4bea3a:create

create index halodb.idx_meddra_seq_pref_term_pt_name on
    halodb.meddra_seq_pref_term (
        pt_name
    );

