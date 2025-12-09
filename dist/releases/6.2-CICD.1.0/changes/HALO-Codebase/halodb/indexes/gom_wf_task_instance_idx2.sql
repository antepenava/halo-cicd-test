-- liquibase formatted sql
-- changeset HALODB:1764329099560 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_idx2.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_idx2.sql:null:befa051be9bca1dcefb05292d02c379ab14835f4:create

create index halodb.gom_wf_task_instance_idx2 on
    halodb.gom_wf_task_instance (
        wf_task_instance_taskid
    );

