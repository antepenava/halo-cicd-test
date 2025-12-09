-- liquibase formatted sql
-- changeset HALODB:1764246583744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_system_baseline.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_system_baseline.sql:null:d97ab1ccb4d16f24ac56f7ac7d0f536e959b250d:create

grant delete on halodb.vw_gom_system_baseline to halo;

grant insert on halodb.vw_gom_system_baseline to halo;

grant select on halodb.vw_gom_system_baseline to halo with grant option;

grant select on halodb.vw_gom_system_baseline to interface_datamart with grant option;

grant update on halodb.vw_gom_system_baseline to halo;

