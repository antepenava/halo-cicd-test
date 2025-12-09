-- liquibase formatted sql
-- changeset HALODB:1764246573774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_activity_reg.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_activity_reg.sql:null:765435837b6bc19df46c73a7314924c8203597e7:create

grant delete on halodb.vw_gom_activity_reg to halo;

grant insert on halodb.vw_gom_activity_reg to halo;

grant select on halodb.vw_gom_activity_reg to halo with grant option;

grant select on halodb.vw_gom_activity_reg to interface_datamart with grant option;

grant update on halodb.vw_gom_activity_reg to halo;

