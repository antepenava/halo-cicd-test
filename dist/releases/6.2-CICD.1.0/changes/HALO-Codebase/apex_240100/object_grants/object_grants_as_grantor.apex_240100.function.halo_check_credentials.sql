-- liquibase formatted sql
-- changeset APEX_240100:1764243441618 stripComments:false  logicalFilePath:HALO-Codebase\apex_240100\object_grants\object_grants_as_grantor.apex_240100.function.halo_check_credentials.sql
-- sqlcl_snapshot src/database/apex_240100/object_grants/object_grants_as_grantor.apex_240100.function.halo_check_credentials.sql:null:eca5e99b90d081ef8626fa6dbd2e6dd34fb53003:create

grant execute on apex_240100.halo_check_credentials to halo;

grant execute on apex_240100.halo_check_credentials to halodb;

