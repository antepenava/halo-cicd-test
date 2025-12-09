-- liquibase formatted sql
-- changeset HALO:1764324644496 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_child_unique_id_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_child_unique_id_seq.sql:null:18d64f6b4b23a13d94d7d3085caa057018d9985b:create

grant alter on halo.gom_process_child_unique_id_seq to halodb;

grant select on halo.gom_process_child_unique_id_seq to halodb;

-- grant select on halo.gom_process_child_unique_id_seq to insiferoot;

