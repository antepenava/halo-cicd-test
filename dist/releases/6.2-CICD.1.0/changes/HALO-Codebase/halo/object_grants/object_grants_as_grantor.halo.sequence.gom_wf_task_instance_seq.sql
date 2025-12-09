-- liquibase formatted sql
-- changeset HALO:1764324646481 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_task_instance_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_task_instance_seq.sql:null:fc447a7347d950c550cf8931b9383fea845b208c:create

grant alter on halo.gom_wf_task_instance_seq to halodb;

grant select on halo.gom_wf_task_instance_seq to halodb;

-- grant select on halo.gom_wf_task_instance_seq to insiferoot;

