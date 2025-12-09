-- liquibase formatted sql
-- changeset HALODB:1764329196552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_last_modified_date.sql:null:a21f3f1dc2e4f4406128443b2f41870bc59ff735:create

create index halodb.idx_meddra_smq_list_last_modified_date on
    halodb.meddra_smq_list (
        last_modified_date
    );

