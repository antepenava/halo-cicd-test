-- liquibase formatted sql
-- changeset HALODB:1764246575988 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dupl_config.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dupl_config.sql:null:163362bcd7fc2241d22402e51e554f953150ffe2:create

grant delete on halodb.vw_gom_dupl_config to halo;

grant insert on halodb.vw_gom_dupl_config to halo;

grant select on halodb.vw_gom_dupl_config to halo;

grant select on halodb.vw_gom_dupl_config to interface_datamart with grant option;

grant update on halodb.vw_gom_dupl_config to halo;

