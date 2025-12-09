-- liquibase formatted sql
-- changeset HALODB:1764329275174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_str_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_str_lmd_e.sql:null:e40df35fd65f968535ed9a598d39d6a6ac048e93:create

create index halodb.idx_whodd_c_str_lmd_e on
    halodb.whodd_c_strength (
        last_modified_date,
        entity_id
    );

