-- liquibase formatted sql
-- changeset HALODB:1764329182901 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_last_modified_date.sql:null:4a0d7da96b80a8caf02afb982ca4f215c62b8c8c:create

create index halodb.idx_meddra_intl_ord_last_modified_date on
    halodb.meddra_intl_ord (
        last_modified_date
    );

