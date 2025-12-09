-- liquibase formatted sql
-- changeset HALODB:1764329271572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_org_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_org_lmd_e.sql:null:3bd73406af2ae8509ba71e6829a571a97485aa00:create

create index halodb.idx_whodd_c_org_lmd_e on
    halodb.whodd_c_organization (
        last_modified_date,
        entity_id
    );

