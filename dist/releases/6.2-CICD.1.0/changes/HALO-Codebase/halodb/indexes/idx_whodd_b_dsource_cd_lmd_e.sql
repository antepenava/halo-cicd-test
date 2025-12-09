-- liquibase formatted sql
-- changeset HALODB:1764329256425 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_cd_lmd_e.sql:null:f8fc1f8b1d1a714c72fe5422eea31d285996c4c0:create

create index halodb.idx_whodd_b_dsource_cd_lmd_e on
    halodb.whodd_b_dsource_cd (
        last_modified_date,
        entity_id
    );

