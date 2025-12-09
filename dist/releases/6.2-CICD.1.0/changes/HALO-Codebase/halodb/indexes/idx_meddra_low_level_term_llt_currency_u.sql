-- liquibase formatted sql
-- changeset HALODB:1764329183381 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_currency_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_currency_u.sql:null:8b42d5db38282ddbca4a90b12e7dafa2596fc9a7:create

create index halodb.idx_meddra_low_level_term_llt_currency_u on
    halodb.meddra_low_level_term ( upper(llt_currency) );

