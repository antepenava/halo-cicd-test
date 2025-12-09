-- liquibase formatted sql
-- changeset HALODB:1764329180864 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_hlgt_code.sql:null:1b2569a73629f3e61ea7b20236b951b552bb378f:create

create index halodb.idx_meddra_hlgt_pref_term_hlgt_code on
    halodb.meddra_hlgt_pref_term (
        hlgt_code
    );

