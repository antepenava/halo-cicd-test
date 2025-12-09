-- liquibase formatted sql
-- changeset HALODB:1764329131142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_last_modified_date.sql:null:3fc1feca22bd80a1e5bcb5885a5c1863ed4fb07f:create

create index halodb.idx_gom_lv_last_modified_date on
    halodb.gom_lv (
        last_modified_date
    );

