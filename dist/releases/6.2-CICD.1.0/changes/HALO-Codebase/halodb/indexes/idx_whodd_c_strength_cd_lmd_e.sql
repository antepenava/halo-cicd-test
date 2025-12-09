-- liquibase formatted sql
-- changeset HALODB:1764329275346 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_strength_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_strength_cd_lmd_e.sql:null:2c55a47b20fc72d28e9c57fb01fd523e81a99967:create

create index halodb.idx_whodd_c_strength_cd_lmd_e on
    halodb.whodd_c_strength_cd (
        last_modified_date,
        entity_id
    );

