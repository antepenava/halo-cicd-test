-- liquibase formatted sql
-- changeset HALODB:1764329147135 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_last_modified_date.sql:null:5fda81a452282ef6493c87c7a20e077f1d8049a4:create

create index halodb.idx_gom_users_in_groups_last_modified_date on
    halodb.gom_users_in_groups (
        last_modified_date
    );

