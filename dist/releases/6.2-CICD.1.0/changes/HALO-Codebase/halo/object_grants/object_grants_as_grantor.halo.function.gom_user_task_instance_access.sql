-- liquibase formatted sql
-- changeset HALO:1764324622498 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_user_task_instance_access.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_user_task_instance_access.sql:null:f34b004d244f2ab7068553068f1f36d136f07a55:create

grant execute on halo.gom_user_task_instance_access to halodb;

-- grant execute on halo.gom_user_task_instance_access to insiferoot;

-- grant execute on halo.gom_user_task_instance_access to utplsql3;

