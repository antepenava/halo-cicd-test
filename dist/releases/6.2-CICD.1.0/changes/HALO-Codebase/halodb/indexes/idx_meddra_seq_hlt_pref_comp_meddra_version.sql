-- liquibase formatted sql
-- changeset HALODB:1764329189257 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_meddra_version.sql:null:f74590c3b91eac4803335a5d93760e44b3aec9cb:create

create index halodb.idx_meddra_seq_hlt_pref_comp_meddra_version on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version
    );

