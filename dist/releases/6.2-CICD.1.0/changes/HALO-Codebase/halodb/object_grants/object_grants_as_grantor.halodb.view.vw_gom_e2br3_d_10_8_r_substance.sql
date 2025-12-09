-- liquibase formatted sql
-- changeset HALODB:1764246577443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_8_r_substance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_8_r_substance.sql:null:6fd896f8cfe93e63f2b253669b672d361e1c4102:create

grant delete on halodb.vw_gom_e2br3_d_10_8_r_substance to halo;

grant insert on halodb.vw_gom_e2br3_d_10_8_r_substance to halo;

grant select on halodb.vw_gom_e2br3_d_10_8_r_substance to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_10_8_r_substance to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_d_10_8_r_substance to halo;

