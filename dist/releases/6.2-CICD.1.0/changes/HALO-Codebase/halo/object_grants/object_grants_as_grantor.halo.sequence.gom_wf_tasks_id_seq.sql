-- liquibase formatted sql
-- changeset HALO:1764324646572 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_tasks_id_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_tasks_id_seq.sql:null:4abd6d9d71beef65e1875daa1e1f5f4338e16c46:create

grant alter on halo.gom_wf_tasks_id_seq to halodb;

grant select on halo.gom_wf_tasks_id_seq to halodb;

-- grant select on halo.gom_wf_tasks_id_seq to insiferoot;

