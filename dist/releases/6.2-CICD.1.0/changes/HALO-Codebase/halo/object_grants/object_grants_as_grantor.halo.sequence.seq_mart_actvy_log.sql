-- liquibase formatted sql
-- changeset HALO:1764246145895 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mart_actvy_log.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mart_actvy_log.sql:null:f1803edec2fdb4d8df3ba82da8337a0126af811f:create

grant select on halo.seq_mart_actvy_log to halodb;

