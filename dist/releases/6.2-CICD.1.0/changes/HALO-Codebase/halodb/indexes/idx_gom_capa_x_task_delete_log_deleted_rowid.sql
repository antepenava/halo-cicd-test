-- liquibase formatted sql
-- changeset HALODB:1764329110115 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_delete_log_deleted_rowid.sql:null:1fbec8eeeeb597606908cd98285a63b772b47c55:create

create index halodb.idx_gom_capa_x_task_delete_log_deleted_rowid on
    halodb.gom_capa_x_task_delete_log (
        deleted_rowid
    );

