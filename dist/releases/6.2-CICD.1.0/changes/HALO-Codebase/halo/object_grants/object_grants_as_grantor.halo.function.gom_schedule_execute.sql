-- liquibase formatted sql
-- changeset HALO:1764324621169 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.gom_schedule_execute.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.gom_schedule_execute.sql:null:06a649ff43b195a7887744acb3c77314e8ffa171:create

grant execute on halo.gom_schedule_execute to halodb;

-- grant execute on halo.gom_schedule_execute to insiferoot;

-- grant execute on halo.gom_schedule_execute to utplsql3;

