-- liquibase formatted sql
-- changeset HALODB:1764329271687 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_org_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_org_name_ver_e.sql:null:0e962def18c1a2b9caf086d85f52cc4cf7b14035:create

create index halodb.idx_whodd_c_org_name_ver_e on
    halodb.whodd_c_organization (
        name,
        whodd_c_version_id,
        entity_id
    );

