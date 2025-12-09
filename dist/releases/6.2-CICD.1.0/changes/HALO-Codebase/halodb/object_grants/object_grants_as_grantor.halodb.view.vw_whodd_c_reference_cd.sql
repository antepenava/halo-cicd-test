-- liquibase formatted sql
-- changeset HALODB:1764246602634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_reference_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_reference_cd.sql:null:32572a1fd8bd550411524dc28cca50156a064804:create

grant delete on halodb.vw_whodd_c_reference_cd to halo;

grant insert on halodb.vw_whodd_c_reference_cd to halo;

grant select on halodb.vw_whodd_c_reference_cd to halo;

grant select on halodb.vw_whodd_c_reference_cd to interface_datamart;

grant update on halodb.vw_whodd_c_reference_cd to halo;

