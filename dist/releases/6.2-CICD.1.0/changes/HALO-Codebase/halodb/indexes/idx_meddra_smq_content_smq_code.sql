-- liquibase formatted sql
-- changeset HALODB:1764329195713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_smq_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_smq_code.sql:null:1ea9d7aec2cd7af91883761f1e0deabbae00b755:create

create index halodb.idx_meddra_smq_content_smq_code on
    halodb.meddra_smq_content (
        smq_code
    );

