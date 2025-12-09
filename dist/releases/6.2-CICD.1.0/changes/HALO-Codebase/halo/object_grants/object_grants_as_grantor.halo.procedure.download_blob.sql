-- liquibase formatted sql
-- changeset HALO:1764324626246 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.download_blob.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.download_blob.sql:null:4349a27c4acd67897e802a1541b1a57838c9a21b:create

grant execute on halo.download_blob to halodb;

-- grant execute on halo.download_blob to insiferoot;

-- grant execute on halo.download_blob to utplsql3;

