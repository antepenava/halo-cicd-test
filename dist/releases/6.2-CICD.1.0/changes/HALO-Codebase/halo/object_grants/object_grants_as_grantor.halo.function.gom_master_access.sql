-- liquibase formatted sql
-- changeset HALO:1764324620206 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_master_access.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_master_access.sql:null:282f4da886f6a945bdfeb672a0769077701a7271:create

grant execute on halo.gom_master_access to halodb;

-- grant execute on halo.gom_master_access to insiferoot;

-- grant execute on halo.gom_master_access to utplsql3;

