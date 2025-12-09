-- liquibase formatted sql
-- changeset HALODB:1764329190598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_intl_ord_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_intl_ord_code.sql:null:1f9e4319738195571a3311529b3ac6c81f2f5449:create

create index halodb.idx_meddra_seq_intl_ord_intl_ord_code on
    halodb.meddra_seq_intl_ord (
        intl_ord_code
    );

