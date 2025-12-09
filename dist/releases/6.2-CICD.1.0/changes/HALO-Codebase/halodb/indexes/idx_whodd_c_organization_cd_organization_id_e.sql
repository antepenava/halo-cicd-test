-- liquibase formatted sql
-- changeset HALODB:1764329271913 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_organization_cd_organization_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_organization_cd_organization_id_e.sql:null:3de824e78e182b9384f302a30e9a6b287ecdfc2f:create

create index halodb.idx_whodd_c_organization_cd_organization_id_e on
    halodb.whodd_c_organization_cd (
        organization_id,
        entity_id
    );

