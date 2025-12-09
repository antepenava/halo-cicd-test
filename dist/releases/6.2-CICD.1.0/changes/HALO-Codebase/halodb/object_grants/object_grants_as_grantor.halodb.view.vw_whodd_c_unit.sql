-- liquibase formatted sql
-- changeset HALODB:1764246602944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_unit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_unit.sql:null:d893c7e38a37c3f430bcaf3da4c32314e92f05a8:create

grant delete on halodb.vw_whodd_c_unit to halo;

grant insert on halodb.vw_whodd_c_unit to halo;

grant select on halodb.vw_whodd_c_unit to halo with grant option;

grant select on halodb.vw_whodd_c_unit to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_unit to halo;

