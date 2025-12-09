-- liquibase formatted sql
-- changeset HALODB:1764246583631 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_search_configuration_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_search_configuration_delete_log.sql:null:c362a099ae90110e78a92f99e2b1577374342afb:create

grant delete on halodb.vw_gom_search_configuration_delete_log to halo;

grant insert on halodb.vw_gom_search_configuration_delete_log to halo;

grant select on halodb.vw_gom_search_configuration_delete_log to halo with grant option;

grant select on halodb.vw_gom_search_configuration_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_search_configuration_delete_log to halo;

