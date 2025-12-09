-- liquibase formatted sql
-- changeset HALODB:1764329264495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_name_specifier_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_name_specifier_e.sql:null:6443342934a5e986d3be0714e4a12904b2f29572:create

create index halodb.idx_whodd_c_full_name_specifier_e on
    halodb.whodd_c_full (
        name_specifier,
        whodd_c_version_id,
        entity_id
    );

