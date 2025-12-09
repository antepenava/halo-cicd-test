-- liquibase formatted sql
-- changeset HALODB:1764329135768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_last_modified_date.sql:null:c2d83e04dbf0ee3bd321daee69fe3ddcc2d6a5b8:create

create index halodb.idx_gom_process_child_last_modified_date on
    halodb.gom_process_child (
        last_modified_date
    );

