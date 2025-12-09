-- liquibase formatted sql
-- changeset HALO:1764324624015 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.amazon_secrets.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.amazon_secrets.sql:null:3a0c028fe3960fbb7403cf7a65d1b89de5f6a6be:create

grant execute on halo.amazon_secrets to halodb;

-- grant execute on halo.amazon_secrets to insiferoot;

-- grant execute on halo.amazon_secrets to utplsql3;

