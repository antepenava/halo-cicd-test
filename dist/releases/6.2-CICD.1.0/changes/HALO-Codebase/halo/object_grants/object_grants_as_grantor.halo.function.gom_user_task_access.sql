-- liquibase formatted sql
-- changeset HALO:1764324622440 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_user_task_access.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_user_task_access.sql:null:f3075e5d598b4e6d441227456ade940d356bbd1d:create

grant execute on halo.gom_user_task_access to halodb;

-- grant execute on halo.gom_user_task_access to insiferoot;

-- grant execute on halo.gom_user_task_access to utplsql3;

