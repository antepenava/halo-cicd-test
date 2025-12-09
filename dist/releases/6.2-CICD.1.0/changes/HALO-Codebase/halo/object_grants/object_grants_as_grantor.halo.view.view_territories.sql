-- liquibase formatted sql
-- changeset HALO:1764246160657 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.view_territories.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.view_territories.sql:null:c87970fa2aaca8746b107e2c1590de5f185d5950:create

grant select on halo.view_territories to interface_datamart;

