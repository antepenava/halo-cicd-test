-- liquibase formatted sql
-- changeset HALODB:1764246579811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_halo_entities.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_halo_entities.sql:null:2deae2c80ee4943e516b1441f59ad5a50db5d850:create

grant delete on halodb.vw_gom_halo_entities to halo;

grant insert on halodb.vw_gom_halo_entities to halo;

grant select on halodb.vw_gom_halo_entities to halo with grant option;

grant select on halodb.vw_gom_halo_entities to interface_datamart with grant option;

grant update on halodb.vw_gom_halo_entities to halo;

