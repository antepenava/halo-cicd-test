-- liquibase formatted sql
-- changeset HALODB:1764246589896 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_device_frequencies.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_device_frequencies.sql:null:1b86dc482ea0f4fd479a26fc828ee92274b32e19:create

grant delete on halodb.vw_mart_dataquery_dec_device_frequencies to halo;

grant insert on halodb.vw_mart_dataquery_dec_device_frequencies to halo;

grant select on halodb.vw_mart_dataquery_dec_device_frequencies to halo with grant option;

grant select on halodb.vw_mart_dataquery_dec_device_frequencies to interface_datamart with grant option;

grant update on halodb.vw_mart_dataquery_dec_device_frequencies to halo;

