-- liquibase formatted sql
-- changeset HALODB:1764246600246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_atc_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_atc_data.sql:null:1d45faf08d38887528cd04e6442a42574ef124f0:create

grant delete on halodb.vw_temp_atc_data to halo;

grant insert on halodb.vw_temp_atc_data to halo;

grant select on halodb.vw_temp_atc_data to halo with grant option;

grant select on halodb.vw_temp_atc_data to interface_datamart with grant option;

grant update on halodb.vw_temp_atc_data to halo;

