-- liquibase formatted sql
-- changeset HALODB:1764246582862 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rca_capa.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rca_capa.sql:null:86e6a287e8c2c1b272369fb1b9fa0e996d3ce04e:create

grant delete on halodb.vw_gom_rca_capa to halo;

grant insert on halodb.vw_gom_rca_capa to halo;

grant select on halodb.vw_gom_rca_capa to halo with grant option;

grant select on halodb.vw_gom_rca_capa to interface_datamart with grant option;

grant update on halodb.vw_gom_rca_capa to halo;

