-- liquibase formatted sql
-- changeset HALO:1764324623561 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.hmacsha256.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.hmacsha256.sql:null:db53bd375c7c61d6b2ff3b0f416394922993d1c9:create

grant execute on halo.hmacsha256 to halodb;

-- grant execute on halo.hmacsha256 to insiferoot;

-- grant execute on halo.hmacsha256 to utplsql3;

