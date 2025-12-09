-- liquibase formatted sql
-- changeset HALODB:1764329098886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_user_other_org_user_idx.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_user_other_org_user_idx.sql:null:2f8896df67383bfc3f656430ec430b5ff4151bcd:create

create index halodb.gom_user_other_org_user_idx on
    halodb.gom_user_other_organizations (
        user_id
    );

