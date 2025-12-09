-- liquibase formatted sql
-- changeset HALODB:1764329138138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_delete_log_deleted_by.sql:null:54bc363ea78ed656ae5b89eb4bf2e799207cfb42:create

create index halodb.idx_gom_process_master_x_territory_delete_log_deleted_by on
    halodb.gom_process_master_x_territory_delete_log (
        deleted_by
    );

