-- liquibase formatted sql
-- changeset HALODB:1764329190808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_last_modified_date.sql:null:922c656d30ced2eb5f564431c96206e5e4d96f1b:create

create index halodb.idx_meddra_seq_intl_ord_last_modified_date on
    halodb.meddra_seq_intl_ord (
        last_modified_date
    );

