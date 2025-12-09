-- liquibase formatted sql
-- changeset HALODB:1764329190470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_primary_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_primary_soc_code.sql:null:54a9e6b1c77c99f8050436f2aff3d796670516a9:create

create index halodb.idx_meddra_seq_hlt_pref_term_primary_soc_code on
    halodb.meddra_seq_hlt_pref_term (
        primary_soc_code
    );

