-- liquibase formatted sql
-- changeset HALODB:1764246589936 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_device_ll.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_device_ll.sql:null:c7a76b3b71ad2595bbce880206154ff67f0d92e4:create

grant delete on halodb.vw_mart_dataquery_dec_device_ll to halo;

grant insert on halodb.vw_mart_dataquery_dec_device_ll to halo;

grant select on halodb.vw_mart_dataquery_dec_device_ll to halo with grant option;

grant select on halodb.vw_mart_dataquery_dec_device_ll to interface_datamart with grant option;

grant update on halodb.vw_mart_dataquery_dec_device_ll to halo;

