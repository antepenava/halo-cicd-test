-- liquibase formatted sql
-- changeset HALO:1764324633502 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_halobot_job.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_halobot_job.sql:null:8bf702aa7191db5e24116080b09ffd9ca0b7ddb1:create

grant execute on halo.gom_halobot_job to halodb;

-- grant execute on halo.gom_halobot_job to insiferoot;

-- grant execute on halo.gom_halobot_job to utplsql3;

