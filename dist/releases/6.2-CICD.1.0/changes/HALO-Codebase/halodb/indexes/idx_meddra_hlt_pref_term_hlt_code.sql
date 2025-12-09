-- liquibase formatted sql
-- changeset HALODB:1764329182111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_hlt_code.sql:null:68a4f1b139291603e6003afc598cc0e0fbc40fa2:create

create index halodb.idx_meddra_hlt_pref_term_hlt_code on
    halodb.meddra_hlt_pref_term (
        hlt_code
    );

