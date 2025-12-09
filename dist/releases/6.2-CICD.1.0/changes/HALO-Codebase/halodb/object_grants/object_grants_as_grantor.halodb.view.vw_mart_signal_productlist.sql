-- liquibase formatted sql
-- changeset HALODB:1764246590266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_signal_productlist.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_signal_productlist.sql:null:bec82f5a5f3ef1aef4bda3c8d4ba770365a5574d:create

grant delete on halodb.vw_mart_signal_productlist to halo;

grant insert on halodb.vw_mart_signal_productlist to halo;

grant select on halodb.vw_mart_signal_productlist to halo with grant option;

grant select on halodb.vw_mart_signal_productlist to interface_datamart with grant option;

grant update on halodb.vw_mart_signal_productlist to halo;

