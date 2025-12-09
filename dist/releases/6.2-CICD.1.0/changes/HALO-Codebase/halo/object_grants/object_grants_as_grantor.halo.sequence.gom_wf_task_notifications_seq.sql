-- liquibase formatted sql
-- changeset HALO:1764324646526 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_task_notifications_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_task_notifications_seq.sql:null:78eceb574f0068c5792c40b3f53a6f971c40c659:create

grant alter on halo.gom_wf_task_notifications_seq to halodb;

grant select on halo.gom_wf_task_notifications_seq to halodb;

-- grant select on halo.gom_wf_task_notifications_seq to insiferoot;

