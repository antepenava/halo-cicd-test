-- liquibase formatted sql
-- changeset HALO:1764324646345 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_id_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_id_seq.sql:null:ab640f6b86d5fd2894148c8d3279aa547b6c657c:create

grant alter on halo.gom_wf_id_seq to halodb;

grant select on halo.gom_wf_id_seq to halodb;

-- grant select on halo.gom_wf_id_seq to insiferoot;

