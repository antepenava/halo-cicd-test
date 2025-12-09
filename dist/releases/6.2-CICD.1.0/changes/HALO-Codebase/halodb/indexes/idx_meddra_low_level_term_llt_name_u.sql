-- liquibase formatted sql
-- changeset HALODB:1764329183471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_name_u.sql:null:c966cecc6cedd0aedcee52a2b80edf9f0823110f:create

create index halodb.idx_meddra_low_level_term_llt_name_u on
    halodb.meddra_low_level_term ( upper(llt_name) );

