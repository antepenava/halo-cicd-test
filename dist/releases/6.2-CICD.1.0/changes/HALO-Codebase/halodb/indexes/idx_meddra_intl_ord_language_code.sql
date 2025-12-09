-- liquibase formatted sql
-- changeset HALODB:1764329182804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_language_code.sql:null:d67861bbde1fa10dea419ff6a46f7630b010ae91:create

create index halodb.idx_meddra_intl_ord_language_code on
    halodb.meddra_intl_ord (
        language_code
    );

