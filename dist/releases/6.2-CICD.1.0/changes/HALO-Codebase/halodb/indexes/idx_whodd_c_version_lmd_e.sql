-- liquibase formatted sql
-- changeset HALODB:1764329279132 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_version_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_version_lmd_e.sql:null:946b71aafcc608f8656491d6ae4c9aae52d32296:create

create index halodb.idx_whodd_c_version_lmd_e on
    halodb.whodd_c_version (
        last_modified_date,
        entity_id
    );

