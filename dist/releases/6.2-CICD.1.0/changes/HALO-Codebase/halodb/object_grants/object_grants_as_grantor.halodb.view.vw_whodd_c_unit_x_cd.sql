-- liquibase formatted sql
-- changeset HALODB:1764246603146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_unit_x_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_unit_x_cd.sql:null:d66cdbf136941e57a5162bbbf153279e7299c1b8:create

grant delete on halodb.vw_whodd_c_unit_x_cd to halo;

grant insert on halodb.vw_whodd_c_unit_x_cd to halo;

grant select on halodb.vw_whodd_c_unit_x_cd to halo;

grant select on halodb.vw_whodd_c_unit_x_cd to interface_datamart;

grant update on halodb.vw_whodd_c_unit_x_cd to halo;

