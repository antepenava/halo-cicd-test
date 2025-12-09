-- liquibase formatted sql
-- changeset HALO:1764324616019 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_check_apex_credentials.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_check_apex_credentials.sql:null:d929330d48746173a7fd00fda932dbc95986957c:create

grant execute on halo.gom_check_apex_credentials to halodb;

-- grant execute on halo.gom_check_apex_credentials to insiferoot;

-- grant execute on halo.gom_check_apex_credentials to utplsql3;

