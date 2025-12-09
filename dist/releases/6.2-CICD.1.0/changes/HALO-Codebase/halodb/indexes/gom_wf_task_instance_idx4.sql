-- liquibase formatted sql
-- changeset HALODB:1764329099683 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_idx4.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_idx4.sql:null:2bd9d8b4ed8d1daa9d491827971d861410d2e084:create

create index halodb.gom_wf_task_instance_idx4 on
    halodb.gom_wf_task_instance (
        wf_task_instance_createtime
    );

