-- liquibase formatted sql
-- changeset HALODB:1764329147198 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_last_modified_date.sql:null:4c90cbbf415c72339b86cee5258a9fbf3482b8cc:create

create index halodb.idx_gom_users_last_modified_date on
    halodb.gom_users (
        last_modified_date
    );

