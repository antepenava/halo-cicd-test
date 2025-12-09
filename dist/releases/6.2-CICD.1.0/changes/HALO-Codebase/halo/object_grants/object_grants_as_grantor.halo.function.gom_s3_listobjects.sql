-- liquibase formatted sql
-- changeset HALO:1764324620912 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_s3_listobjects.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_s3_listobjects.sql:null:d7a8f1312aa476ea769129d14ad7609198e29da7:create

grant execute on halo.gom_s3_listobjects to halodb;

-- grant execute on halo.gom_s3_listobjects to insiferoot;

-- grant execute on halo.gom_s3_listobjects to utplsql3;

