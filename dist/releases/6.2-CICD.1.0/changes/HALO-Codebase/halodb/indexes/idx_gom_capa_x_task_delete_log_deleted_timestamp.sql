-- liquibase formatted sql
-- changeset HALODB:1764329110179 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_delete_log_deleted_timestamp.sql:null:df64b26e0afde9317f77c41b57440b4b3c4fd347:create

create index halodb.idx_gom_capa_x_task_delete_log_deleted_timestamp on
    halodb.gom_capa_x_task_delete_log (
        deleted_timestamp
    );

