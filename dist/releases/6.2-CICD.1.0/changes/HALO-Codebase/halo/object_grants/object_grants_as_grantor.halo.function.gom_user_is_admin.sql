-- liquibase formatted sql
-- changeset HALO:1764324621918 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_user_is_admin.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_user_is_admin.sql:null:fca639cf5ab04e188780e8a4b5e6423b074c38c8:create

grant execute on halo.gom_user_is_admin to halodb;

-- grant execute on halo.gom_user_is_admin to insiferoot;

-- grant execute on halo.gom_user_is_admin to utplsql3;

