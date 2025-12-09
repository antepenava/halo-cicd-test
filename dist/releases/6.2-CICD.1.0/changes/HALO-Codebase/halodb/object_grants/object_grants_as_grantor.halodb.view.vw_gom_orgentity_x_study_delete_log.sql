-- liquibase formatted sql
-- changeset HALODB:1764246581697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_orgentity_x_study_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_orgentity_x_study_delete_log.sql:null:6c377ea9ffaa12b2ae2dc0d276eb1bace00b325b:create

grant delete on halodb.vw_gom_orgentity_x_study_delete_log to halo;

grant insert on halodb.vw_gom_orgentity_x_study_delete_log to halo;

grant select on halodb.vw_gom_orgentity_x_study_delete_log to halo with grant option;

grant select on halodb.vw_gom_orgentity_x_study_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_orgentity_x_study_delete_log to halo;

