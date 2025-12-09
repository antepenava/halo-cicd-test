-- liquibase formatted sql
-- changeset HALODB:1764246603063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_unit_l_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_unit_l_cd.sql:null:06e4fb8a4974748be394f98403f1ac613e697c3e:create

grant delete on halodb.vw_whodd_c_unit_l_cd to halo;

grant insert on halodb.vw_whodd_c_unit_l_cd to halo;

grant select on halodb.vw_whodd_c_unit_l_cd to halo;

grant select on halodb.vw_whodd_c_unit_l_cd to interface_datamart;

grant update on halodb.vw_whodd_c_unit_l_cd to halo;

