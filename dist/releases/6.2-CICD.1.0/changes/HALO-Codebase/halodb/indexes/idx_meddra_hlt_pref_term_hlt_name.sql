-- liquibase formatted sql
-- changeset HALODB:1764329182168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_hlt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_hlt_name.sql:null:fa5c403766ca1776940602335a6e967fe72cf0c6:create

create index halodb.idx_meddra_hlt_pref_term_hlt_name on
    halodb.meddra_hlt_pref_term (
        hlt_name
    );

