-- liquibase formatted sql
-- changeset HALODB:1764329183431 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_name.sql:null:df63f0ef1ee00810758d9f3bd97d65a2c7b4e1b3:create

create index halodb.idx_meddra_low_level_term_llt_name on
    halodb.meddra_low_level_term (
        llt_name
    );

