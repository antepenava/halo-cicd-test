-- liquibase formatted sql
-- changeset HALODB:1764329189743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_hlt_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_hlt_action_code.sql:null:4d927a57c087b5cd021ef66e9422ca23ec619703:create

create index halodb.idx_meddra_seq_hlt_pref_term_hlt_action_code on
    halodb.meddra_seq_hlt_pref_term (
        hlt_action_code
    );

