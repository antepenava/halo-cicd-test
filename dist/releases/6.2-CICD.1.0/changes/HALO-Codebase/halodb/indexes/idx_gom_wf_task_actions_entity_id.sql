-- liquibase formatted sql
-- changeset HALODB:1764329147973 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_entity_id.sql:null:9132924caa2e0b4ef7ef472c88a8158b46cbb15e:create

create index halodb.idx_gom_wf_task_actions_entity_id on
    halodb.gom_wf_task_actions (
        entity_id
    );

