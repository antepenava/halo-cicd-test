-- liquibase formatted sql
-- changeset HALODB:1764329179549 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_llt_currency.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_llt_currency.sql:null:858398244ec035243e025a361137c17379881676:create

create index halodb.idx_meddra_history_llt_currency on
    halodb.meddra_history (
        llt_currency
    );

