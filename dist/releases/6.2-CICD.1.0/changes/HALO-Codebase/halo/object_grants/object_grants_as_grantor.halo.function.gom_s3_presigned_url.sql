-- liquibase formatted sql
-- changeset HALO:1764324621072 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_s3_presigned_url.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_s3_presigned_url.sql:null:0218967eda54fad932291e0310455faab9e5f7b9:create

grant execute on halo.gom_s3_presigned_url to halodb;

-- grant execute on halo.gom_s3_presigned_url to insiferoot;

-- grant execute on halo.gom_s3_presigned_url to utplsql3;

