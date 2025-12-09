-- liquibase formatted sql
-- changeset HALODB:1764329189194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_last_modified_date.sql:null:e9cab325e386e9ec04bcb1bb8bed7f4b330af3b7:create

create index halodb.idx_meddra_seq_hlt_pref_comp_last_modified_date on
    halodb.meddra_seq_hlt_pref_comp (
        last_modified_date
    );

