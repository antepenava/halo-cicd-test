-- liquibase formatted sql
-- changeset HALODB:1764246573812 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_activity_reg_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_activity_reg_delete_log.sql:null:d21f531538695965a99d5148b9c4336868b603f4:create

grant delete on halodb.vw_gom_activity_reg_delete_log to halo;

grant insert on halodb.vw_gom_activity_reg_delete_log to halo;

grant select on halodb.vw_gom_activity_reg_delete_log to halo with grant option;

grant select on halodb.vw_gom_activity_reg_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_activity_reg_delete_log to halo;

