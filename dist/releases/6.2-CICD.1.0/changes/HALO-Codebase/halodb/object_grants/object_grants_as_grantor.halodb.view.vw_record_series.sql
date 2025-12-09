-- liquibase formatted sql
-- changeset HALODB:1764246599670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_record_series.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_record_series.sql:null:aadad2ec550e4753a10996d0ad70c3d497545eab:create

grant delete on halodb.vw_record_series to halo;

grant insert on halodb.vw_record_series to halo;

grant select on halodb.vw_record_series to halo with grant option;

grant select on halodb.vw_record_series to interface_datamart with grant option;

grant update on halodb.vw_record_series to halo;

