-- liquibase formatted sql
-- changeset HALO:1764324624619 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.halo_ctx.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.halo_ctx.sql:null:97d126eafbf0b1dac77ab56de83fede45dfdddf5:create

grant debug on halo.halo_ctx to halodb;

grant execute on halo.halo_ctx to halodb;

-- grant execute on halo.halo_ctx to utplsql3;

