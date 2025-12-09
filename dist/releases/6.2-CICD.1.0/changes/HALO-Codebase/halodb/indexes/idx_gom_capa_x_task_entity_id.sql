-- liquibase formatted sql
-- changeset HALODB:1764329110374 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_entity_id.sql:null:8693f6d38595d7ff4cff8fdf2c50a64d8c611b8d:create

create index halodb.idx_gom_capa_x_task_entity_id on
    halodb.gom_capa_x_task (
        entity_id
    );

