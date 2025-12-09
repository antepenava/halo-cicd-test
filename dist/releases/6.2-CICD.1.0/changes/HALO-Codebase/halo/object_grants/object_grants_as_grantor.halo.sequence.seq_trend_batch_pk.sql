-- liquibase formatted sql
-- changeset HALO:1764324667217 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_trend_batch_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_trend_batch_pk.sql:null:ef7ce5c58761f9a71eb46d4e27db58ff5b44d1d5:create

grant alter on halo.seq_trend_batch_pk to halodb;

grant select on halo.seq_trend_batch_pk to halodb;

-- grant select on halo.seq_trend_batch_pk to insiferoot;

