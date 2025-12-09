-- liquibase formatted sql
-- changeset HALODB:1764329271969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_organization_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_organization_cd_type_e.sql:null:2fea4f39f3102f50975f77db5d370f4d536e22d0:create

create index halodb.idx_whodd_c_organization_cd_type_e on
    halodb.whodd_c_organization_cd (
        cd_type,
        entity_id
    );

