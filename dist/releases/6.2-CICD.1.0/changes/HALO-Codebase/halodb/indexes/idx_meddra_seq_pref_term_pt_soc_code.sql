-- liquibase formatted sql
-- changeset HALODB:1764329193439 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_pt_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_pt_soc_code.sql:null:d0ddb894fd3d83586358dece8bac110030d85aae:create

create index halodb.idx_meddra_seq_pref_term_pt_soc_code on
    halodb.meddra_seq_pref_term (
        pt_soc_code
    );

