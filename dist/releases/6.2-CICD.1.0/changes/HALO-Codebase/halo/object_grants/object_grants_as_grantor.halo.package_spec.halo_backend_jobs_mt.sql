-- liquibase formatted sql
-- changeset HALO:1764324624523 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.halo_backend_jobs_mt.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.halo_backend_jobs_mt.sql:null:663d2e5c0b189f3e50a663dfdb4a1f9ff668ecb2:create

grant execute on halo.halo_backend_jobs_mt to halodb;

-- grant execute on halo.halo_backend_jobs_mt to utplsql3;

