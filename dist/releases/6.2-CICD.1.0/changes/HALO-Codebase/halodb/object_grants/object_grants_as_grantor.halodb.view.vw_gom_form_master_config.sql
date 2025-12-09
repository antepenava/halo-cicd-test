-- liquibase formatted sql
-- changeset HALODB:1764246579564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_form_master_config.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_form_master_config.sql:null:435fb5fc32d8091fa82749143ab0cbae243095fe:create

grant delete on halodb.vw_gom_form_master_config to halo;

grant insert on halodb.vw_gom_form_master_config to halo;

grant select on halodb.vw_gom_form_master_config to halo with grant option;

grant select on halodb.vw_gom_form_master_config to interface_datamart with grant option;

grant update on halodb.vw_gom_form_master_config to halo;

