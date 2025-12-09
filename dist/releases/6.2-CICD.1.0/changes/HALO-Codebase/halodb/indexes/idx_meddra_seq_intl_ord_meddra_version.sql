-- liquibase formatted sql
-- changeset HALODB:1764329190881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_meddra_version.sql:null:d0c2a3e3c73f1f3fc224ac21e8a2e56e71d5bacd:create

create index halodb.idx_meddra_seq_intl_ord_meddra_version on
    halodb.meddra_seq_intl_ord (
        meddra_version
    );

