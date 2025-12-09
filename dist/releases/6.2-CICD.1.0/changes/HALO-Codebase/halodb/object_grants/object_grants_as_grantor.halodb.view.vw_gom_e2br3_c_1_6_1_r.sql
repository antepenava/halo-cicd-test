-- liquibase formatted sql
-- changeset HALODB:1764246576621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_1_6_1_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_1_6_1_r.sql:null:5d2fb4b003938ebd13dea7ceb26cd714446b54c8:create

grant delete on halodb.vw_gom_e2br3_c_1_6_1_r to halo;

grant insert on halodb.vw_gom_e2br3_c_1_6_1_r to halo;

grant select on halodb.vw_gom_e2br3_c_1_6_1_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_1_6_1_r to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_c_1_6_1_r to halo;

