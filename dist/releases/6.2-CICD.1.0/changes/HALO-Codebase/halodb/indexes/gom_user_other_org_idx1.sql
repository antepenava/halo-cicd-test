-- liquibase formatted sql
-- changeset HALODB:1764329098824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_user_other_org_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_user_other_org_idx1.sql:null:7d2e173a6f3910b96bffa83fd13e7009c46366ae:create

create index halodb.gom_user_other_org_idx1 on
    halodb.gom_user_other_organizations (
        orgentity_id
    );

