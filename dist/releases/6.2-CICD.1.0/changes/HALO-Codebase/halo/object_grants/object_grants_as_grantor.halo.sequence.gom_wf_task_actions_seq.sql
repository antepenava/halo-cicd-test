-- liquibase formatted sql
-- changeset HALO:1764324646439 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_task_actions_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_task_actions_seq.sql:null:8a91bd59b2baed472b87dfb6ee05236375d32699:create

grant alter on halo.gom_wf_task_actions_seq to halodb;

grant select on halo.gom_wf_task_actions_seq to halodb;

-- grant select on halo.gom_wf_task_actions_seq to insiferoot;

