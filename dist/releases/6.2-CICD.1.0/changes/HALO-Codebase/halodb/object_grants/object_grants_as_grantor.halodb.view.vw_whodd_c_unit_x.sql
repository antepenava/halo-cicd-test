-- liquibase formatted sql
-- changeset HALODB:1764246603104 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_unit_x.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_unit_x.sql:null:0f353d1949428e5642dc304e41a80527031a87d7:create

grant delete on halodb.vw_whodd_c_unit_x to halo;

grant insert on halodb.vw_whodd_c_unit_x to halo;

grant select on halodb.vw_whodd_c_unit_x to halo with grant option;

grant select on halodb.vw_whodd_c_unit_x to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_unit_x to halo;

