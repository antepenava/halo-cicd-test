-- liquibase formatted sql
-- changeset HALODB:1764329195824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_addition_version_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_addition_version_u.sql:null:8ce844f69335f34d3cdab4068a424e68cd34d7d7:create

create index halodb.idx_meddra_smq_content_term_addition_version_u on
    halodb.meddra_smq_content ( upper(term_addition_version) );

