-- liquibase formatted sql
-- changeset HALODB:1764329110240 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_delete_log_entity_id.sql:null:c546b3bb4dedabf576f340311025ba001d87ab40:create

create index halodb.idx_gom_capa_x_task_delete_log_entity_id on
    halodb.gom_capa_x_task_delete_log (
        entity_id
    );

