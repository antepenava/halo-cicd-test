-- liquibase formatted sql
-- changeset HALODB:1764246583525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_schedule_instances.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_schedule_instances.sql:null:3d0234910c6f1e58587e0daf27588532b91ac464:create

grant delete on halodb.vw_gom_schedule_instances to halo;

grant insert on halodb.vw_gom_schedule_instances to halo;

grant select on halodb.vw_gom_schedule_instances to halo with grant option;

grant select on halodb.vw_gom_schedule_instances to interface_datamart with grant option;

grant update on halodb.vw_gom_schedule_instances to halo;

