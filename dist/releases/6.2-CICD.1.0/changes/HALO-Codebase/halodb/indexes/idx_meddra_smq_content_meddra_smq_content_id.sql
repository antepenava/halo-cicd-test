-- liquibase formatted sql
-- changeset HALODB:1764329195404 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_meddra_smq_content_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_meddra_smq_content_id.sql:null:b0e695f0b4338f60e2f1e56d7d2d1d9599d8a620:create

create index halodb.idx_meddra_smq_content_meddra_smq_content_id on
    halodb.meddra_smq_content (
        meddra_smq_content_id
    );

