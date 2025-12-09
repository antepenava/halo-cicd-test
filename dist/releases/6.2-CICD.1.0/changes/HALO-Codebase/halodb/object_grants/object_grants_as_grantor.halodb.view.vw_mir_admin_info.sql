-- liquibase formatted sql
-- changeset HALODB:1764246592811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_admin_info.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_admin_info.sql:null:1bcdd6f9806da57e61ee63187d09f50e02da8c83:create

grant delete on halodb.vw_mir_admin_info to halo;

grant insert on halodb.vw_mir_admin_info to halo;

grant select on halodb.vw_mir_admin_info to halo with grant option;

grant select on halodb.vw_mir_admin_info to interface_datamart with grant option;

grant update on halodb.vw_mir_admin_info to halo;

