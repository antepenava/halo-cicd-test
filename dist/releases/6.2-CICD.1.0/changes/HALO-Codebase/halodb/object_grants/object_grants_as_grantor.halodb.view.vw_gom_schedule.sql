-- liquibase formatted sql
-- changeset HALODB:1764246583456 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_schedule.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_schedule.sql:null:3a2f9df993a5e18bf63a3436b1dc6c3421d14fba:create

grant delete on halodb.vw_gom_schedule to halo;

grant insert on halodb.vw_gom_schedule to halo;

grant select on halodb.vw_gom_schedule to halo with grant option;

grant select on halodb.vw_gom_schedule to interface_datamart with grant option;

grant update on halodb.vw_gom_schedule to halo;

