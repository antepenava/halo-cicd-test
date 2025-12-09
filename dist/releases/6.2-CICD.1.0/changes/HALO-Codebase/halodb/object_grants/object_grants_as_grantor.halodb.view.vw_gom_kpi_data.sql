-- liquibase formatted sql
-- changeset HALODB:1764246580071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_kpi_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_kpi_data.sql:null:0c43e06154f675f189c2a7ddfde0f434e3617628:create

grant delete on halodb.vw_gom_kpi_data to halo;

grant insert on halodb.vw_gom_kpi_data to halo;

grant select on halodb.vw_gom_kpi_data to halo with grant option;

grant select on halodb.vw_gom_kpi_data to interface_datamart with grant option;

grant update on halodb.vw_gom_kpi_data to halo;

