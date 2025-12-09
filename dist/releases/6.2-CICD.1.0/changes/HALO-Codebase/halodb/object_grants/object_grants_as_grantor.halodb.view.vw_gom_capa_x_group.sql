-- liquibase formatted sql
-- changeset HALODB:1764246574328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_capa_x_group.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_capa_x_group.sql:null:62692244891be2feea20520cb842e31e994cfe35:create

grant delete on halodb.vw_gom_capa_x_group to halo;

grant insert on halodb.vw_gom_capa_x_group to halo;

grant select on halodb.vw_gom_capa_x_group to halo with grant option;

grant select on halodb.vw_gom_capa_x_group to interface_datamart with grant option;

grant update on halodb.vw_gom_capa_x_group to halo;

