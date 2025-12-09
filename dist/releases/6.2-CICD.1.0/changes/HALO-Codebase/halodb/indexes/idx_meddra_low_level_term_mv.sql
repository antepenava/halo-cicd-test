-- liquibase formatted sql
-- changeset HALODB:1764329183513 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_mv.sql:null:97cab23c8b851817bcb6343b0d632222fb8549ad:create

create index halodb.idx_meddra_low_level_term_mv on
    halodb.meddra_low_level_term (
        meddra_version
    );

