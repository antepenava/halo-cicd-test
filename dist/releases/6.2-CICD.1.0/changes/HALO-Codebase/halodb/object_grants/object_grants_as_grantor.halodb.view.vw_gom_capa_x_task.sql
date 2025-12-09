-- liquibase formatted sql
-- changeset HALODB:1764246574418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_capa_x_task.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_capa_x_task.sql:null:b7ebb838e8a72195940a5f58741e4c3f479b10c9:create

grant delete on halodb.vw_gom_capa_x_task to halo;

grant insert on halodb.vw_gom_capa_x_task to halo;

grant select on halodb.vw_gom_capa_x_task to halo with grant option;

grant select on halodb.vw_gom_capa_x_task to interface_datamart with grant option;

grant update on halodb.vw_gom_capa_x_task to halo;

