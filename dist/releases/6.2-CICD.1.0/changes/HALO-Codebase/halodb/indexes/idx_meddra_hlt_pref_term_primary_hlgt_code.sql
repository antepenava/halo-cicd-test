-- liquibase formatted sql
-- changeset HALODB:1764329182690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_primary_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_primary_hlgt_code.sql:null:6ec552451d26cded1ac08d2374cf58bdaba66335:create

create index halodb.idx_meddra_hlt_pref_term_primary_hlgt_code on
    halodb.meddra_hlt_pref_term (
        primary_hlgt_code
    );

