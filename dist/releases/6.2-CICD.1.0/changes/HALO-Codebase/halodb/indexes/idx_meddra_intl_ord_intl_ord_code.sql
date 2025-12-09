-- liquibase formatted sql
-- changeset HALODB:1764329182747 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_intl_ord_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_intl_ord_code.sql:null:29e6ba998c42bb316b9dcb36553391d7bff7d4a6:create

create index halodb.idx_meddra_intl_ord_intl_ord_code on
    halodb.meddra_intl_ord (
        intl_ord_code
    );

