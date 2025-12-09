-- liquibase formatted sql
-- changeset HALO:1764324620959 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_s3_listobjects_count.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_s3_listobjects_count.sql:null:9bb786fc953c1f2d7c8d91bd50aaf6147118a003:create

grant execute on halo.gom_s3_listobjects_count to halodb;

-- grant execute on halo.gom_s3_listobjects_count to insiferoot;

-- grant execute on halo.gom_s3_listobjects_count to utplsql3;

