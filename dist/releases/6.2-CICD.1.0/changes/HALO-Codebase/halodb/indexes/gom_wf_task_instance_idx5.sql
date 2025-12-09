-- liquibase formatted sql
-- changeset HALODB:1764329099742 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_idx5.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_idx5.sql:null:35955447594b76bea5865ccf6f1cbd153f7f4c9f:create

create index halodb.gom_wf_task_instance_idx5 on
    halodb.gom_wf_task_instance ( nvl(wf_task_instance_completed, 0) );

