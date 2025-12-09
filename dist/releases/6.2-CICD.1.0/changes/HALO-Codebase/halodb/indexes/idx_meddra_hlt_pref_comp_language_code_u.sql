-- liquibase formatted sql
-- changeset HALODB:1764329181550 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_language_code_u.sql:null:c8557ca0dad8f94674ddf1d16b7c0e07aacb0942:create

create index halodb.idx_meddra_hlt_pref_comp_language_code_u on
    halodb.meddra_hlt_pref_comp ( upper(language_code) );

