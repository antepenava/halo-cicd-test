-- liquibase formatted sql
-- changeset HALODB:1764329271856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_organization_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_organization_cd_lmd_e.sql:null:b00620b1bed9a2313214c5a0beddc967b7f7934e:create

create index halodb.idx_whodd_c_organization_cd_lmd_e on
    halodb.whodd_c_organization_cd (
        last_modified_date,
        entity_id
    );

