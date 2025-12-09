-- liquibase formatted sql
-- changeset HALODB:1764329188991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_hlt_code.sql:null:dca3b0b4432a664369d7478a90f52eedebf5b91c:create

create index halodb.idx_meddra_seq_hlt_pref_comp_hlt_code on
    halodb.meddra_seq_hlt_pref_comp (
        hlt_code
    );

