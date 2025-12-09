-- liquibase formatted sql
-- changeset HALODB:1764329182395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_last_modified_date.sql:null:a5e4162ddaa743793fee5d4427160ffdcff393d3:create

create index halodb.idx_meddra_hlt_pref_term_last_modified_date on
    halodb.meddra_hlt_pref_term (
        last_modified_date
    );

