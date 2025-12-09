-- liquibase formatted sql
-- changeset HALO:1764324660205 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_fsca_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_fsca_pk.sql:null:07c448fbb04ff99de144a3ea21a494dc8f4ad645:create

grant alter on halo.seq_mir_fsca_pk to halodb;

grant select on halo.seq_mir_fsca_pk to halodb;

-- grant select on halo.seq_mir_fsca_pk to insiferoot;

