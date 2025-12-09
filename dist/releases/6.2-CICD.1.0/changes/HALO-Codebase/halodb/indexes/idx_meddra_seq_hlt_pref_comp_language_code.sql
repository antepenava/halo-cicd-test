-- liquibase formatted sql
-- changeset HALODB:1764329189059 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_language_code.sql:null:5466c19ebeb5dc2416af1a8b9d931e019e7f2733:create

create index halodb.idx_meddra_seq_hlt_pref_comp_language_code on
    halodb.meddra_seq_hlt_pref_comp (
        language_code
    );

