-- liquibase formatted sql
-- changeset HALODB:1764329264694 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_preferred_name_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_preferred_name_e.sql:null:7708f55e5bdcaf2bec50ba4d5acf4209c1938ae4:create

create index halodb.idx_whodd_c_full_preferred_name_e on
    halodb.whodd_c_full (
        preferred_name,
        whodd_c_version_id,
        entity_id
    );

