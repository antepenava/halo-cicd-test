-- liquibase formatted sql
-- changeset HALODB:1764329180109 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_name_u.sql:null:9501c298026442c20915a1b88a7902b557082e60:create

create index halodb.idx_meddra_history_term_name_u on
    halodb.meddra_history ( upper(term_name) );

