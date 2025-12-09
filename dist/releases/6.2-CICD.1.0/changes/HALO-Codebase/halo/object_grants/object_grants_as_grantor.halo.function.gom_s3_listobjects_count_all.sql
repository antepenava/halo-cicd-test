-- liquibase formatted sql
-- changeset HALO:1764324621009 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_s3_listobjects_count_all.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_s3_listobjects_count_all.sql:null:ca6130b292660fbcc4b93a3c3e455b292b51aa3a:create

grant execute on halo.gom_s3_listobjects_count_all to halodb;

-- grant execute on halo.gom_s3_listobjects_count_all to insiferoot;

-- grant execute on halo.gom_s3_listobjects_count_all to utplsql3;

