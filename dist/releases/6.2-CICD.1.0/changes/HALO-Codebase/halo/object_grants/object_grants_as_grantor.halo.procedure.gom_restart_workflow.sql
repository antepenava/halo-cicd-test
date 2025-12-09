-- liquibase formatted sql
-- changeset HALO:1764324636445 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.procedure.gom_restart_workflow.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.procedure.gom_restart_workflow.sql:null:e76d1841fdbff25b8ae2ffda5c2c4d0dc9481f9f:create

grant execute on halo.gom_restart_workflow to halodb;

-- grant execute on halo.gom_restart_workflow to insiferoot;

-- grant execute on halo.gom_restart_workflow to utplsql3;

