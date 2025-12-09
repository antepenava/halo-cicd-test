-- liquibase formatted sql
-- changeset HALO:1764324620857 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_s3_getobject.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_s3_getobject.sql:null:e9c2c06709d14beb4ba5c3bda9319faf6554cd61:create

grant execute on halo.gom_s3_getobject to halodb;

-- grant execute on halo.gom_s3_getobject to insiferoot;

-- grant execute on halo.gom_s3_getobject to utplsql3;

