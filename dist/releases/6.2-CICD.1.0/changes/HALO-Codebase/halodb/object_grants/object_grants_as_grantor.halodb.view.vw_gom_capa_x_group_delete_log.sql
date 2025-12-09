-- liquibase formatted sql
-- changeset HALODB:1764246574371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_capa_x_group_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_capa_x_group_delete_log.sql:null:d446dd7ede9f1815a68a7cc986ad4ec620197cf5:create

grant delete on halodb.vw_gom_capa_x_group_delete_log to halo;

grant insert on halodb.vw_gom_capa_x_group_delete_log to halo;

grant select on halodb.vw_gom_capa_x_group_delete_log to halo with grant option;

grant select on halodb.vw_gom_capa_x_group_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_capa_x_group_delete_log to halo;

