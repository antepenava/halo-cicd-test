-- liquibase formatted sql
-- changeset HALO:1764324646703 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.halo_bot_log_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.halo_bot_log_seq.sql:null:916ef0a2b77bb8cc76550b3c5c24ede7ab646042:create

grant alter on halo.halo_bot_log_seq to halodb;

grant select on halo.halo_bot_log_seq to halodb;

-- grant select on halo.halo_bot_log_seq to insiferoot;

