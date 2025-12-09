-- liquibase formatted sql
-- changeset HALODB:1764246581411 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_orgentities.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_orgentities.sql:null:d28fc501fb700da76302cd725a779945d3b06864:create

grant delete on halodb.vw_gom_orgentities to halo;

grant insert on halodb.vw_gom_orgentities to halo;

grant select on halodb.vw_gom_orgentities to halo with grant option;

grant select on halodb.vw_gom_orgentities to interface_datamart with grant option;

grant update on halodb.vw_gom_orgentities to halo;

