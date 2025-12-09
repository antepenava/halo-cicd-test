-- liquibase formatted sql
-- changeset HALODB:1764246580755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_temp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_temp.sql:null:f23acbd6949580b0491d65e7415875cbdcd738ab:create

grant delete on halodb.vw_gom_lv_temp to halo;

grant insert on halodb.vw_gom_lv_temp to halo;

grant select on halodb.vw_gom_lv_temp to halo with grant option;

grant select on halodb.vw_gom_lv_temp to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_temp to halo;

