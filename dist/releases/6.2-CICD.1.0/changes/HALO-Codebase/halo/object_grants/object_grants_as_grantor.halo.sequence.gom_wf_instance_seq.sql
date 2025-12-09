-- liquibase formatted sql
-- changeset HALO:1764324646395 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_wf_instance_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_wf_instance_seq.sql:null:65967c2e1c4a46170305291c108d1d0ef9aa56a4:create

grant alter on halo.gom_wf_instance_seq to halodb;

grant select on halo.gom_wf_instance_seq to halodb;

-- grant select on halo.gom_wf_instance_seq to insiferoot;

