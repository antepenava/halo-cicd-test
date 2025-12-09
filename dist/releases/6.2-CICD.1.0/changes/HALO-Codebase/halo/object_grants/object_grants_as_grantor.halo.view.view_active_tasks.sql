-- liquibase formatted sql
-- changeset HALO:1764246160573 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.view_active_tasks.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.view_active_tasks.sql:null:8ebf0c672b54323945d1d9ef0327a6ea27e95cdb:create

grant select on halo.view_active_tasks to interface_datamart;

