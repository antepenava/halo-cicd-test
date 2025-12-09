-- liquibase formatted sql
-- changeset HALODB:1764329145318 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_last_modified_date.sql:null:dffda594a7141af710ab25ccf0a7e43ea4275a10:create

create index halodb.idx_gom_user_other_organizations_last_modified_date on
    halodb.gom_user_other_organizations (
        last_modified_date
    );

