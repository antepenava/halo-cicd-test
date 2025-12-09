-- liquibase formatted sql
-- changeset HALODB:1764329189680 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_pt_code.sql:null:950b5ba21742fbe07fc7173c9e67e2f5a4c9c564:create

create index halodb.idx_meddra_seq_hlt_pref_comp_pt_code on
    halodb.meddra_seq_hlt_pref_comp (
        pt_code
    );

