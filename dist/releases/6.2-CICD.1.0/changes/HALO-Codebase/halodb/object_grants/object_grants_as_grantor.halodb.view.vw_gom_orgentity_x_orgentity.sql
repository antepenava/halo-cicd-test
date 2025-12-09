-- liquibase formatted sql
-- changeset HALODB:1764246581547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_orgentity_x_orgentity.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_orgentity_x_orgentity.sql:null:8f7455747179ff143b8a88c4589a33231a4f6fb4:create

grant delete on halodb.vw_gom_orgentity_x_orgentity to halo;

grant insert on halodb.vw_gom_orgentity_x_orgentity to halo;

grant select on halodb.vw_gom_orgentity_x_orgentity to halo with grant option;

grant select on halodb.vw_gom_orgentity_x_orgentity to interface_datamart with grant option;

grant update on halodb.vw_gom_orgentity_x_orgentity to halo;

