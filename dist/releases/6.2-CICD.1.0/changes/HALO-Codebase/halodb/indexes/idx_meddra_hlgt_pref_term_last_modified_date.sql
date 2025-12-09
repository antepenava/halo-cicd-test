-- liquibase formatted sql
-- changeset HALODB:1764329181114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_last_modified_date.sql:null:2073c8dc4674ac623cc5d47114bb1a3a839b97c9:create

create index halodb.idx_meddra_hlgt_pref_term_last_modified_date on
    halodb.meddra_hlgt_pref_term (
        last_modified_date
    );

