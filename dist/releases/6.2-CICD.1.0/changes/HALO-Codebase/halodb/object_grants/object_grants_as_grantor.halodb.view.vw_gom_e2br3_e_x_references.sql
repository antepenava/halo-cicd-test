-- liquibase formatted sql
-- changeset HALODB:1764246578132 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_e_x_references.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_e_x_references.sql:null:b940df2aee50a688b7a95ea11b5bee454009c617:create

grant delete on halodb.vw_gom_e2br3_e_x_references to halo;

grant insert on halodb.vw_gom_e2br3_e_x_references to halo;

grant select on halodb.vw_gom_e2br3_e_x_references to halo with grant option;

grant select on halodb.vw_gom_e2br3_e_x_references to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_e_x_references to halo;

