-- liquibase formatted sql
-- changeset HALODB:1764329272029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_organization_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_organization_cd_whodd_c_new_version_id_e.sql:null:243ecf74f73f2d505572c09e9eee4a2b4ff9fc58:create

create index halodb.idx_whodd_c_organization_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_organization_cd (
        whodd_c_new_version_id,
        entity_id
    );

