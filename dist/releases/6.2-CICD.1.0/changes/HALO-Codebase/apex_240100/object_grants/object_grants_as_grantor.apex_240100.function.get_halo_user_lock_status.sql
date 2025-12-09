-- liquibase formatted sql
-- changeset APEX_240100:1764243441544 stripComments:false  logicalFilePath:HALO-Codebase\apex_240100\object_grants\object_grants_as_grantor.apex_240100.function.get_halo_user_lock_status.sql
-- sqlcl_snapshot src/database/apex_240100/object_grants/object_grants_as_grantor.apex_240100.function.get_halo_user_lock_status.sql:null:136ff04af3652c48108121e761fed6e7125ecbc4:create

grant execute on apex_240100.get_halo_user_lock_status to halo;

grant execute on apex_240100.get_halo_user_lock_status to halodb;

