-- liquibase formatted sql
-- changeset HALODB:1764329148436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_entity_id.sql:null:0a734b769ec93db11881bf3d73129dc7da8fa614:create

create index halodb.idx_gom_wf_task_notifications_entity_id on
    halodb.gom_wf_task_notifications (
        entity_id
    );

