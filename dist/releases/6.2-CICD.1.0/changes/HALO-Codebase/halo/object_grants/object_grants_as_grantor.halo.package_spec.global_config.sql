-- liquibase formatted sql
-- changeset HALO:1764324624269 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.global_config.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.global_config.sql:null:cb5356b1336f21d9669291e7c299ba4007df6c28:create

grant execute on halo.global_config to halodb;

-- grant execute on halo.global_config to utplsql3;

