-- liquibase formatted sql
-- changeset HALODB:1764246586541 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_event_product_line.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_event_product_line.sql:null:ba1576068600af4c921bd971542e9bd51d12ff7c:create

grant delete on halodb.vw_icsr_event_product_line to halo;

grant insert on halodb.vw_icsr_event_product_line to halo;

grant select on halodb.vw_icsr_event_product_line to halo with grant option;

grant select on halodb.vw_icsr_event_product_line to interface_datamart with grant option;

grant update on halodb.vw_icsr_event_product_line to halo;

