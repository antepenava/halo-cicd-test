-- liquibase formatted sql
-- changeset HALODB:1764329271510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_org_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_org_id_ver_e.sql:null:1c579058fbcf860ba1116cc1598a37da55c41e92:create

create unique index halodb.idx_whodd_c_org_id_ver_e on
    halodb.whodd_c_organization (
        organization_id,
        whodd_c_version_id,
        entity_id
    );

