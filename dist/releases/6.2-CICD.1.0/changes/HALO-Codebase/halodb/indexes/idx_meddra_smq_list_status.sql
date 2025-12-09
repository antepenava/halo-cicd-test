-- liquibase formatted sql
-- changeset HALODB:1764329197447 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_status.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_status.sql:null:ff019fe61e302692a7a534d4c1cbeda2648f6585:create

create index halodb.idx_meddra_smq_list_status on
    halodb.meddra_smq_list (
        status
    );

