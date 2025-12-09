-- liquibase formatted sql
-- changeset HALO:1764324628460 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_azure_login.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_azure_login.sql:null:c8627834028292b6a344757841d4a588c8440f02:create

grant execute on halo.gom_azure_login to halodb;

-- grant execute on halo.gom_azure_login to insiferoot;

-- grant execute on halo.gom_azure_login to utplsql3;

