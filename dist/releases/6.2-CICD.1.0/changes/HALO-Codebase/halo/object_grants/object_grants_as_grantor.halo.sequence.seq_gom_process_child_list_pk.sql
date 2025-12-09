-- liquibase formatted sql
-- changeset HALO:1764324653471 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_process_child_list_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_process_child_list_pk.sql:null:bd6ae17214c20261f67e05d25b3a230654b0f10a:create

grant alter on halo.seq_gom_process_child_list_pk to halodb;

grant select on halo.seq_gom_process_child_list_pk to halodb;

-- grant select on halo.seq_gom_process_child_list_pk to insiferoot;

