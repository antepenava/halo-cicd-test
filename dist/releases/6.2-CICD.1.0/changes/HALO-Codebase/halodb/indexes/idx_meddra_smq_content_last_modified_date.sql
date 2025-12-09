-- liquibase formatted sql
-- changeset HALODB:1764329195355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_last_modified_date.sql:null:b325b8ef64d8c2539d83a5a786516f8760aff684:create

create index halodb.idx_meddra_smq_content_last_modified_date on
    halodb.meddra_smq_content (
        last_modified_date
    );

