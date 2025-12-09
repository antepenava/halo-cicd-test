-- liquibase formatted sql
-- changeset HALODB:1764329110057 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_delete_log_deleted_by.sql:null:9de44598fdb936f0466e9f03cb7c1b82d56cc8f3:create

create index halodb.idx_gom_capa_x_task_delete_log_deleted_by on
    halodb.gom_capa_x_task_delete_log (
        deleted_by
    );

