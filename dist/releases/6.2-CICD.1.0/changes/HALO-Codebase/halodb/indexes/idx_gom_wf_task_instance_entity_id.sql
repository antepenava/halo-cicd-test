-- liquibase formatted sql
-- changeset HALODB:1764329148081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_instance_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_instance_entity_id.sql:null:662d4a43f981bfc46685a68cad06e3cb6636e568:create

create index halodb.idx_gom_wf_task_instance_entity_id on
    halodb.gom_wf_task_instance (
        entity_id
    );

