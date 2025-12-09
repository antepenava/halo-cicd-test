-- liquibase formatted sql
-- changeset HALODB:1764329150191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_linked_records_mlm.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_linked_records_mlm.sql:null:c8e759831d243912f07a1bb3ddab02fd2ccfc48c:create

create index halodb.idx_gpm_linked_records_mlm on
    halodb.gom_process_master_linked_records (
        master_id,
        linked_master_id
    );

