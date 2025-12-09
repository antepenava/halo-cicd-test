-- liquibase formatted sql
-- changeset HALO:1764246136563 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_tasks_sortorder_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_tasks_sortorder_seq.sql:null:861475639f7d5f33e456259edcc1a6667707944a:create

grant select on halo.gom_wf_tasks_sortorder_seq to halodb;

