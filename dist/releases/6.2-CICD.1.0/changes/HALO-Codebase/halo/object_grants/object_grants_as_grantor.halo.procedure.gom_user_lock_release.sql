-- liquibase formatted sql
-- changeset HALO:1764324639827 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_user_lock_release.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_user_lock_release.sql:null:d9bbc8f234d58c8e162326b825642470203e4969:create

grant execute on halo.gom_user_lock_release to halodb;

-- grant execute on halo.gom_user_lock_release to insiferoot;

-- grant execute on halo.gom_user_lock_release to utplsql3;

