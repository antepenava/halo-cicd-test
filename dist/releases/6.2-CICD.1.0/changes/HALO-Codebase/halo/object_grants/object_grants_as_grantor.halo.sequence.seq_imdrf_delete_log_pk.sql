-- liquibase formatted sql
-- changeset HALO:1764246145513 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_imdrf_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_imdrf_delete_log_pk.sql:null:ea30e9c4417e7303fb377f55257629f24d91a357:create

grant select on halo.seq_imdrf_delete_log_pk to halodb;

