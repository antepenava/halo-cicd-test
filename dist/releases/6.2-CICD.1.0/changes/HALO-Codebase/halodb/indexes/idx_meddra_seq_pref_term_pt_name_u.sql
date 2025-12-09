-- liquibase formatted sql
-- changeset HALODB:1764329193376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_pt_name_u.sql:null:d26f71f3205fc0d89e3dc2c3c541699a384b4ad3:create

create index halodb.idx_meddra_seq_pref_term_pt_name_u on
    halodb.meddra_seq_pref_term ( upper(pt_name) );

