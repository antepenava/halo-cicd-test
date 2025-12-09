-- liquibase formatted sql
-- changeset HALO:1764324656275 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_map_reported_device_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_map_reported_device_pk.sql:null:e75dd3a72683c02b60fa9aed048ca14e16acbeb8:create

grant alter on halo.seq_map_reported_device_pk to halodb;

grant select on halo.seq_map_reported_device_pk to halodb;

-- grant select on halo.seq_map_reported_device_pk to insiferoot;

