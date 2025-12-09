-- liquibase formatted sql
-- changeset HALODB:1764246601633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_manufacturers.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_manufacturers.sql:null:7a2a2995c4d8736e7e87f6d07690beda187f25e4:create

grant delete on halodb.vw_whodd_b_manufacturers to halo;

grant insert on halodb.vw_whodd_b_manufacturers to halo;

grant select on halodb.vw_whodd_b_manufacturers to halo with grant option;

grant select on halodb.vw_whodd_b_manufacturers to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_manufacturers to halo;

