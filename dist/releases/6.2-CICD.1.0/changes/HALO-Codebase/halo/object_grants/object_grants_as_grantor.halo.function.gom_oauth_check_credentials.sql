-- liquibase formatted sql
-- changeset HALO:1764324620480 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_oauth_check_credentials.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_oauth_check_credentials.sql:null:4bcb7d5120c4a7c336fb7489fbe3be7e26163818:create

grant execute on halo.gom_oauth_check_credentials to halodb;

-- grant execute on halo.gom_oauth_check_credentials to insiferoot;

-- grant execute on halo.gom_oauth_check_credentials to utplsql3;

