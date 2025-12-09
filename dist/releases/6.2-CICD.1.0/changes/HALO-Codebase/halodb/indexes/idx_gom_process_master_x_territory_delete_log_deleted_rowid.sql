-- liquibase formatted sql
-- changeset HALODB:1764329138211 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_delete_log_deleted_rowid.sql:null:e7da6ddbd8a8671d780b6281e5542b3274788141:create

create index halodb.idx_gom_process_master_x_territory_delete_log_deleted_rowid on
    halodb.gom_process_master_x_territory_delete_log (
        deleted_rowid
    );

