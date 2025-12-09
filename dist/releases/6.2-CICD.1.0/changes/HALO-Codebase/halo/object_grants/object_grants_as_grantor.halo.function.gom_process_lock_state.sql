-- liquibase formatted sql
-- changeset HALO:1764324620536 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_process_lock_state.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_process_lock_state.sql:null:5a366efb822aab1a2d4882f5c9fb9aaaba946f21:create

grant execute on halo.gom_process_lock_state to halodb;

-- grant execute on halo.gom_process_lock_state to insiferoot;

-- grant execute on halo.gom_process_lock_state to utplsql3;

