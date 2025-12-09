-- liquibase formatted sql
-- changeset HALODB:1764329271631 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_org_name_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_org_name_u_ver_e.sql:null:95e34300d5dd1fb112e5b9a10ce221a82cf1f946:create

create index halodb.idx_whodd_c_org_name_u_ver_e on
    halodb.whodd_c_organization ( upper(name),
        whodd_c_version_id,
        entity_id
    );

