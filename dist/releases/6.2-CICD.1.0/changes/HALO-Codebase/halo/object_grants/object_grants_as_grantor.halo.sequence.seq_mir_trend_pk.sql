-- liquibase formatted sql
-- changeset HALO:1764324662296 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_trend_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_trend_pk.sql:null:bd70d7f02cf244357ab9cf397e78e7b74d35bc18:create

grant alter on halo.seq_mir_trend_pk to halodb;

grant select on halo.seq_mir_trend_pk to halodb;

-- grant select on halo.seq_mir_trend_pk to insiferoot;

