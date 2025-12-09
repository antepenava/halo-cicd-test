-- liquibase formatted sql
-- changeset HALODB:1764246600621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_temp_whodd_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_temp_whodd_data.sql:null:9a1b352ca603487339d5e12e34c62c35ea5210d2:create

grant delete on halodb.vw_temp_whodd_data to halo;

grant insert on halodb.vw_temp_whodd_data to halo;

grant select on halodb.vw_temp_whodd_data to halo with grant option;

grant select on halodb.vw_temp_whodd_data to interface_datamart with grant option;

grant update on halodb.vw_temp_whodd_data to halo;

