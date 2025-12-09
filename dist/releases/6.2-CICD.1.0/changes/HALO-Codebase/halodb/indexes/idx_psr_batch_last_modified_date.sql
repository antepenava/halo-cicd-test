-- liquibase formatted sql
-- changeset HALODB:1764329250127 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_last_modified_date.sql:null:52e097c8672a9b078f99d02fc3fd48eb0e340e1f:create

create index halodb.idx_psr_batch_last_modified_date on
    halodb.psr_batch (
        last_modified_date
    );

