-- liquibase formatted sql
-- changeset HALODB:1764329097813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_ulr_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_ulr_idx1.sql:null:ddc90f6b5f9101e340647634ab289112f42b725d:create

create index halodb.gom_process_master_ulr_idx1 on
    halodb.gom_process_master_user_locks_released (
        master_id,
        revision
    );

