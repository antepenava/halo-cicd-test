-- liquibase formatted sql
-- changeset HALODB:1764329099807 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_idx6.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_idx6.sql:null:6312e2c33ddc6f7a77db75d6f6254fb7adb9cc40:create

create index halodb.gom_wf_task_instance_idx6 on
    halodb.gom_wf_task_instance ( nvl(wf_flag_task_step, 0) );

