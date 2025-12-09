-- liquibase formatted sql
-- changeset HALO:1764324644454 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_child_sequence_no_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_child_sequence_no_seq.sql:null:34dddd9e4beb25dbc42738015d4b437a2edad38c:create

grant alter on halo.gom_process_child_sequence_no_seq to halodb;

grant select on halo.gom_process_child_sequence_no_seq to halodb;

-- grant select on halo.gom_process_child_sequence_no_seq to insiferoot;

