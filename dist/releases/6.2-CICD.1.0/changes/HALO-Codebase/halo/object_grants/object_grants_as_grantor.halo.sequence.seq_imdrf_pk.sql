-- liquibase formatted sql
-- changeset HALO:1764246145737 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_imdrf_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_imdrf_pk.sql:null:fe33cce704ce957026b62278731dd90a8f96f6fe:create

grant select on halo.seq_imdrf_pk to halodb;

