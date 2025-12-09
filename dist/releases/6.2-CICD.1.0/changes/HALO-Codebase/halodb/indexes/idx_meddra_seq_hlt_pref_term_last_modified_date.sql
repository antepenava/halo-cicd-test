-- liquibase formatted sql
-- changeset HALODB:1764329190139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_last_modified_date.sql:null:7891f4efcb4f0a3dbde3be1145eafbca11624bf3:create

create index halodb.idx_meddra_seq_hlt_pref_term_last_modified_date on
    halodb.meddra_seq_hlt_pref_term (
        last_modified_date
    );

