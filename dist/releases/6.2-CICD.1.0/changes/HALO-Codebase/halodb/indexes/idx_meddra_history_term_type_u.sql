-- liquibase formatted sql
-- changeset HALODB:1764329180204 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_type_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_type_u.sql:null:9a0cafb86fd18d8e490d78be21405130a6d436f1:create

create index halodb.idx_meddra_history_term_type_u on
    halodb.meddra_history ( upper(term_type) );

