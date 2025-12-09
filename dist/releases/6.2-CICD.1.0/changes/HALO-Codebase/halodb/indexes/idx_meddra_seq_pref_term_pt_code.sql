-- liquibase formatted sql
-- changeset HALODB:1764329193185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_pt_code.sql:null:84d97a75c462ca10111a95db99a4b98d62627599:create

create index halodb.idx_meddra_seq_pref_term_pt_code on
    halodb.meddra_seq_pref_term (
        pt_code
    );

