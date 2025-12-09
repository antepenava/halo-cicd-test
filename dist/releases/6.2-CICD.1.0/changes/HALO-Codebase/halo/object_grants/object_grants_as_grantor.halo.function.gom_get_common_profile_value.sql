-- liquibase formatted sql
-- changeset HALO:1764324618933 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_get_common_profile_value.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_get_common_profile_value.sql:null:aaff48bf93cfa79b52d3e8a7c2a20c60b615f82a:create

grant debug on halo.gom_get_common_profile_value to halodb;

grant execute on halo.gom_get_common_profile_value to halodb;

-- grant execute on halo.gom_get_common_profile_value to insiferoot;

grant execute on halo.gom_get_common_profile_value to interface_datamart;

-- grant execute on halo.gom_get_common_profile_value to utplsql3;

