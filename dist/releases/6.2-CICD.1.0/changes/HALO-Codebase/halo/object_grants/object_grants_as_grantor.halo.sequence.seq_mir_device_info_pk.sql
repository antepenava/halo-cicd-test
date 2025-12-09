-- liquibase formatted sql
-- changeset HALO:1764324659835 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_device_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_device_info_pk.sql:null:0422c3dcd0e46dd167f4be30c6eaa8e8e4023cd7:create

grant alter on halo.seq_mir_device_info_pk to halodb;

grant select on halo.seq_mir_device_info_pk to halodb;

-- grant select on halo.seq_mir_device_info_pk to insiferoot;

