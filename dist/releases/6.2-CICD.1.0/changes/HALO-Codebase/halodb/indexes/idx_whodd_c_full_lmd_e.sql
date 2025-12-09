-- liquibase formatted sql
-- changeset HALODB:1764329264107 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_lmd_e.sql:null:583467a641b0f5c0e77d5b437315629f4f67a982:create

create index halodb.idx_whodd_c_full_lmd_e on
    halodb.whodd_c_full (
        last_modified_date,
        entity_id
    );

