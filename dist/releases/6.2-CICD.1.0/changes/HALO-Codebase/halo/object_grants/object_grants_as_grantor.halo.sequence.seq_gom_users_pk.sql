-- liquibase formatted sql
-- changeset HALO:1764246144410 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_users_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_users_pk.sql:null:3e5b3bab1248ed57cf88e018ee43fabd82ed1df5:create

grant select on halo.seq_gom_users_pk to halodb;

