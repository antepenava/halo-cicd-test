-- liquibase formatted sql
-- changeset HALODB:1764246602675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_strength.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_strength.sql:null:eaf912caa4ef773dd51ddf5b17054bb26632403d:create

grant delete on halodb.vw_whodd_c_strength to halo;

grant insert on halodb.vw_whodd_c_strength to halo;

grant select on halodb.vw_whodd_c_strength to halo with grant option;

grant select on halodb.vw_whodd_c_strength to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_strength to halo;

