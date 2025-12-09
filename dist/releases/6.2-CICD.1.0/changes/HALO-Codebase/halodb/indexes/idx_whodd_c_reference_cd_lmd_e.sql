-- liquibase formatted sql
-- changeset HALODB:1764329274833 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_reference_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_reference_cd_lmd_e.sql:null:4e097918b2da6bf3f1b2b4e976d6806ce2596144:create

create index halodb.idx_whodd_c_reference_cd_lmd_e on
    halodb.whodd_c_reference_cd (
        last_modified_date,
        entity_id
    );

