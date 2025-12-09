-- liquibase formatted sql
-- changeset HALODB:1764246590025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_ll.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_ll.sql:null:9403d17f1406a0b936ecc204939dd889f7cf6301:create

grant delete on halodb.vw_mart_dataquery_dec_ll to halo;

grant insert on halodb.vw_mart_dataquery_dec_ll to halo;

grant select on halodb.vw_mart_dataquery_dec_ll to halo with grant option;

grant select on halodb.vw_mart_dataquery_dec_ll to interface_datamart with grant option;

grant update on halodb.vw_mart_dataquery_dec_ll to halo;

