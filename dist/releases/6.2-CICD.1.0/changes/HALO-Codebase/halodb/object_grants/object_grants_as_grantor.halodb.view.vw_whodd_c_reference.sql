-- liquibase formatted sql
-- changeset HALODB:1764246602597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_reference.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_reference.sql:null:6cb54c2cd033f971905c3ec743e120cb0a705659:create

grant delete on halodb.vw_whodd_c_reference to halo;

grant insert on halodb.vw_whodd_c_reference to halo;

grant select on halodb.vw_whodd_c_reference to halo with grant option;

grant select on halodb.vw_whodd_c_reference to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_reference to halo;

