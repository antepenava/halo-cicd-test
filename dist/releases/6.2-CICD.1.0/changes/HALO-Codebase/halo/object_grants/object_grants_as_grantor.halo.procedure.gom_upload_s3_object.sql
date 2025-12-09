-- liquibase formatted sql
-- changeset HALO:1764324639595 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_upload_s3_object.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_upload_s3_object.sql:null:4a2cc9981e42c9767d06fb729f12808e8a803fc3:create

grant execute on halo.gom_upload_s3_object to halodb;

-- grant execute on halo.gom_upload_s3_object to insiferoot;

-- grant execute on halo.gom_upload_s3_object to utplsql3;

