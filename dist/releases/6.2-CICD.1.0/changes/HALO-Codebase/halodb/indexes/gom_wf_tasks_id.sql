-- liquibase formatted sql
-- changeset HALODB:1764329099926 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_tasks_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_tasks_id.sql:null:d1899cfe658ef483b3816b191d1a1f6bd3d44fb2:create

create index halodb.gom_wf_tasks_id on
    halodb.gom_wf_tasks (
        wf_task_id
    );

