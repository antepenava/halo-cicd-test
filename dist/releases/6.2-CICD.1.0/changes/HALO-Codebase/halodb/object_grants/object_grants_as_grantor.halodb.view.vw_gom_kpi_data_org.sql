-- liquibase formatted sql
-- changeset HALODB:1764246580113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_kpi_data_org.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_kpi_data_org.sql:null:873c8ac51908b683671fcd049035a6f493fdf90a:create

grant delete on halodb.vw_gom_kpi_data_org to halo;

grant insert on halodb.vw_gom_kpi_data_org to halo;

grant select on halodb.vw_gom_kpi_data_org to halo with grant option;

grant select on halodb.vw_gom_kpi_data_org to interface_datamart with grant option;

grant update on halodb.vw_gom_kpi_data_org to halo;

