-- liquibase formatted sql
-- changeset HALODB:1764246595639 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_sae.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_sae.sql:null:7ad8302f13081e87b1663ed2949053908767b7d7:create

grant delete on halodb.vw_mir_sae to halo;

grant insert on halodb.vw_mir_sae to halo;

grant select on halodb.vw_mir_sae to halo with grant option;

grant select on halodb.vw_mir_sae to interface_datamart with grant option;

grant update on halodb.vw_mir_sae to halo;

