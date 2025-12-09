-- liquibase formatted sql
-- changeset HALO:1764324616801 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_current_record_version.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_current_record_version.sql:null:cbea179427f037ed403e4bffe444b56ce60b4be5:create

grant debug on halo.gom_current_record_version to halodb;

grant execute on halo.gom_current_record_version to halodb;

-- grant execute on halo.gom_current_record_version to insiferoot;

-- grant execute on halo.gom_current_record_version to utplsql3;

