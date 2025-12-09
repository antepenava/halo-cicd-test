-- liquibase formatted sql
-- changeset HALODB:1764329196376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_weight.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_weight.sql:null:5847d0197a11c60c9488975f9b5647cebe3859c6:create

create index halodb.idx_meddra_smq_content_term_weight on
    halodb.meddra_smq_content (
        term_weight
    );

