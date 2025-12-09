-- liquibase formatted sql
-- changeset HALO:1764324624189 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.event_management.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.event_management.sql:null:5c39db93be9d4782c1bdeac78c3db78c2cda83b4:create

grant execute on halo.event_management to halodb;

-- grant execute on halo.event_management to insiferoot;

-- grant execute on halo.event_management to utplsql3;

