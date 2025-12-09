-- liquibase formatted sql
-- changeset HALODB:1764246599859 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sales_mart_dataqueryrun_dec_ll.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sales_mart_dataqueryrun_dec_ll.sql:null:a28fbe716ac2d7619aa0b60ad1d9cd93c910c5f5:create

grant delete on halodb.vw_sales_mart_dataqueryrun_dec_ll to halo;

grant insert on halodb.vw_sales_mart_dataqueryrun_dec_ll to halo;

grant select on halodb.vw_sales_mart_dataqueryrun_dec_ll to halo;

grant select on halodb.vw_sales_mart_dataqueryrun_dec_ll to interface_datamart with grant option;

grant update on halodb.vw_sales_mart_dataqueryrun_dec_ll to halo;

