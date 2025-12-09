-- liquibase formatted sql
-- changeset HALODB:1764329099277 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_actions_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_actions_id.sql:null:afbe9dfd6f6a2a0fda94cdb1ca61ebdffe5dc0d1:create

create index halodb.gom_wf_task_actions_id on
    halodb.gom_wf_task_actions (
        id
    );

