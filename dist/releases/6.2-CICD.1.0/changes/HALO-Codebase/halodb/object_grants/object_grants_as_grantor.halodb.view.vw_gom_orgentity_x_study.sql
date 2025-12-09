-- liquibase formatted sql
-- changeset HALODB:1764246581641 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_orgentity_x_study.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_orgentity_x_study.sql:null:67f1c44c37e2a0cf647dfd70da20ac09e8889b46:create

grant delete on halodb.vw_gom_orgentity_x_study to halo;

grant insert on halodb.vw_gom_orgentity_x_study to halo;

grant select on halodb.vw_gom_orgentity_x_study to halo with grant option;

grant select on halodb.vw_gom_orgentity_x_study to interface_datamart with grant option;

grant update on halodb.vw_gom_orgentity_x_study to halo;

