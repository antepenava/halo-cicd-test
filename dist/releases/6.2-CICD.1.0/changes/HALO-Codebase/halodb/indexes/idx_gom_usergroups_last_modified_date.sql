-- liquibase formatted sql
-- changeset HALODB:1764329146280 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_usergroups_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_usergroups_last_modified_date.sql:null:dbe8377d1f5b05aa06685f1cc29066610961a5cd:create

create index halodb.idx_gom_usergroups_last_modified_date on
    halodb.gom_usergroups (
        last_modified_date
    );

