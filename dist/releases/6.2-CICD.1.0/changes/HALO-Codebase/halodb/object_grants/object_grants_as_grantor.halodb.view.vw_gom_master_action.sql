-- liquibase formatted sql
-- changeset HALODB:1764246580830 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_master_action.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_master_action.sql:null:5acbf558c16ecbe631ee7be679c277d2d4a40065:create

grant delete on halodb.vw_gom_master_action to halo;

grant insert on halodb.vw_gom_master_action to halo;

grant select on halodb.vw_gom_master_action to halo with grant option;

grant select on halodb.vw_gom_master_action to interface_datamart with grant option;

grant update on halodb.vw_gom_master_action to halo;

