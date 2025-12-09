-- liquibase formatted sql
-- changeset HALODB:1764246580276 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_linked_products.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_linked_products.sql:null:b4a7875149eb4d53bf72aef7cce29df97dfd98e3:create

grant delete on halodb.vw_gom_linked_products to halo;

grant insert on halodb.vw_gom_linked_products to halo;

grant select on halodb.vw_gom_linked_products to halo with grant option;

grant select on halodb.vw_gom_linked_products to interface_datamart with grant option;

grant update on halodb.vw_gom_linked_products to halo;

