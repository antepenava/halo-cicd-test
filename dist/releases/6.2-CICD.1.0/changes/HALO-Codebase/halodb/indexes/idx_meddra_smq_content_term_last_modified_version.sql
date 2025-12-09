-- liquibase formatted sql
-- changeset HALODB:1764329196032 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_last_modified_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_last_modified_version.sql:null:5a3a70cfe4fd7cea014bed657d30be96fda8fa80:create

create index halodb.idx_meddra_smq_content_term_last_modified_version on
    halodb.meddra_smq_content (
        term_last_modified_version
    );

