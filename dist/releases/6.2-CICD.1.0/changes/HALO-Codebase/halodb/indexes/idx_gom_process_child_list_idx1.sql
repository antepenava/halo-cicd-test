-- liquibase formatted sql
-- changeset HALODB:1764329135825 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_list_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_list_idx1.sql:null:4750e2c0b89b10a56329ac048ab46d8982812150:create

create index halodb.idx_gom_process_child_list_idx1 on
    halodb.gom_process_child_list (
        master_id,
        master_revision,
        page_id
    );

