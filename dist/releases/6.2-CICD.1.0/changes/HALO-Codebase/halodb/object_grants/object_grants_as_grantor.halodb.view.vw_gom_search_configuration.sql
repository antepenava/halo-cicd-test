-- liquibase formatted sql
-- changeset HALODB:1764246583598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_search_configuration.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_search_configuration.sql:null:ca1d64b7bd876e54d323ee394c8b2a5fba1a4899:create

grant delete on halodb.vw_gom_search_configuration to halo;

grant insert on halodb.vw_gom_search_configuration to halo;

grant select on halodb.vw_gom_search_configuration to halo with grant option;

grant select on halodb.vw_gom_search_configuration to interface_datamart with grant option;

grant update on halodb.vw_gom_search_configuration to halo;

