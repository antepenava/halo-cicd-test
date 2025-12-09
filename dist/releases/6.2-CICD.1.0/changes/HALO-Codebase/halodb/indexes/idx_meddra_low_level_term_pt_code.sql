-- liquibase formatted sql
-- changeset HALODB:1764329183734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_pt_code.sql:null:2d19dc62c2117788cb20fef6afb3dc14e1a244e7:create

create index halodb.idx_meddra_low_level_term_pt_code on
    halodb.meddra_low_level_term (
        pt_code
    );

