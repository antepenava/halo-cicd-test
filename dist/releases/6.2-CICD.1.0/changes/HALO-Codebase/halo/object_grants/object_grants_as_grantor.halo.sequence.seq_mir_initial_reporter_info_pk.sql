-- liquibase formatted sql
-- changeset HALO:1764324660553 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_initial_reporter_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_initial_reporter_info_pk.sql:null:da4916e1ed38513db869e904e9394cc315f94196:create

grant alter on halo.seq_mir_initial_reporter_info_pk to halodb;

grant select on halo.seq_mir_initial_reporter_info_pk to halodb;

-- grant select on halo.seq_mir_initial_reporter_info_pk to insiferoot;

