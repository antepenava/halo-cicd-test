-- liquibase formatted sql
-- changeset HALO:1764324641284 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_app_log_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_app_log_seq.sql:null:c9c0572cd2bd78ee5004e138a284b6e561791de9:create

grant alter on halo.gom_app_log_seq to halodb;

grant select on halo.gom_app_log_seq to halodb;

-- grant select on halo.gom_app_log_seq to insiferoot;

