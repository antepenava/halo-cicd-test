-- liquibase formatted sql
-- changeset HALODB:1764329183342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_currency.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_currency.sql:null:d6c5ccb9e84e6708eeb72c19e9af57e3d2f95281:create

create index halodb.idx_meddra_low_level_term_llt_currency on
    halodb.meddra_low_level_term (
        llt_currency
    );

