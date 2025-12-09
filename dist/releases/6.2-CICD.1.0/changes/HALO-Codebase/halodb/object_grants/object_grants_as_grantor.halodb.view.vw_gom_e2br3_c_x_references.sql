-- liquibase formatted sql
-- changeset HALODB:1764246577145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_x_references.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_x_references.sql:null:631200aa79e2656d356703949a4e40b491855b10:create

grant delete on halodb.vw_gom_e2br3_c_x_references to halo;

grant insert on halodb.vw_gom_e2br3_c_x_references to halo;

grant select on halodb.vw_gom_e2br3_c_x_references to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_x_references to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_c_x_references to halo;

