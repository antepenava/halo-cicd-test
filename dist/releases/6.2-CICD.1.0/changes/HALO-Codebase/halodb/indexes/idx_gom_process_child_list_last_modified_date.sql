-- liquibase formatted sql
-- changeset HALODB:1764329135879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_list_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_list_last_modified_date.sql:null:ea77d9fb7b4d1f57762f3a53b2e7bd1512c5bbb2:create

create index halodb.idx_gom_process_child_list_last_modified_date on
    halodb.gom_process_child_list (
        last_modified_date
    );

