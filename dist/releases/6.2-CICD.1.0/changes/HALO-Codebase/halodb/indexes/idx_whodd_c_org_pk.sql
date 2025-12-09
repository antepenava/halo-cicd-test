-- liquibase formatted sql
-- changeset HALODB:1764329271748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_org_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_org_pk.sql:null:5c8748b86dc0795ff7f0ca9c6af679443cdb81f6:create

create unique index halodb.idx_whodd_c_org_pk on
    halodb.whodd_c_organization (
        whodd_c_organization_id
    );

