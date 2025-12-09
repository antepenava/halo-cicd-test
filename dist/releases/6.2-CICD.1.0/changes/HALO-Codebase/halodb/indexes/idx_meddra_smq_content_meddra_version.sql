-- liquibase formatted sql
-- changeset HALODB:1764329195458 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_meddra_version.sql:null:d4527a3b56a11b87a1e8a15e49d38d08cac3ca8f:create

create index halodb.idx_meddra_smq_content_meddra_version on
    halodb.meddra_smq_content (
        meddra_version
    );

