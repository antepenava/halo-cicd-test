-- liquibase formatted sql
-- changeset HALO:1764246155647 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_trend_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_trend_batch_delete_log_pk.sql:null:cd2b11142c3899cde9100b4c23438b2e7d0ca528:create

grant select on halo.seq_trend_batch_delete_log_pk to halodb;

