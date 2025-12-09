-- liquibase formatted sql
-- changeset HALO:1764324620640 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_process_user_lock_state.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_process_user_lock_state.sql:null:8917d3093db0a0ff9e64ac22d425b46abb290989:create

grant execute on halo.gom_process_user_lock_state to halodb;

-- grant execute on halo.gom_process_user_lock_state to insiferoot;

-- grant execute on halo.gom_process_user_lock_state to utplsql3;

