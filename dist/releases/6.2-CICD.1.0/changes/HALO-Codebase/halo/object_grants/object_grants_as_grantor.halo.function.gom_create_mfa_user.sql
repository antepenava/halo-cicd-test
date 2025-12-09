-- liquibase formatted sql
-- changeset HALO:1764324616634 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_create_mfa_user.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_create_mfa_user.sql:null:8d2a63dd4051163458b888c1ea41bd3050145340:create

grant execute on halo.gom_create_mfa_user to halodb;

-- grant execute on halo.gom_create_mfa_user to insiferoot;

-- grant execute on halo.gom_create_mfa_user to utplsql3;

