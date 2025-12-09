-- liquibase formatted sql
-- changeset HALODB:1764329254883 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_cntrs_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_cntrs_lmd_e.sql:null:429a5d786ba8f1cb490f37e01624b60f64d7af7a:create

create index halodb.idx_whodd_b_cntrs_lmd_e on
    halodb.whodd_b_countries (
        last_modified_date,
        entity_id
    );

