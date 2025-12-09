-- liquibase formatted sql
-- changeset HALODB:1764329181374 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_primary_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_primary_soc_code.sql:null:c9d48a00c63c965a8041debc49fe3255479e62fd:create

create index halodb.idx_meddra_hlgt_pref_term_primary_soc_code on
    halodb.meddra_hlgt_pref_term (
        primary_soc_code
    );

