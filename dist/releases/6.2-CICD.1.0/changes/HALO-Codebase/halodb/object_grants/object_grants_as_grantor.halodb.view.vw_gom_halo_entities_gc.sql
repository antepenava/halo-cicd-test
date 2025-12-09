-- liquibase formatted sql
-- changeset HALODB:1764246579857 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_halo_entities_gc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_halo_entities_gc.sql:null:0ce149e09c797d1644155be3bdbe94172640d7f6:create

grant delete on halodb.vw_gom_halo_entities_gc to halo;

grant insert on halodb.vw_gom_halo_entities_gc to halo;

grant select on halodb.vw_gom_halo_entities_gc to halo with grant option;

grant select on halodb.vw_gom_halo_entities_gc to interface_datamart with grant option;

grant update on halodb.vw_gom_halo_entities_gc to halo;

