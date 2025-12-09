-- liquibase formatted sql
-- changeset HALODB:1764246602753 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_substance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_substance.sql:null:425c59ebe015f8f286e82ef8e950db749e1e5523:create

grant delete on halodb.vw_whodd_c_substance to halo;

grant insert on halodb.vw_whodd_c_substance to halo;

grant select on halodb.vw_whodd_c_substance to halo with grant option;

grant select on halodb.vw_whodd_c_substance to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_substance to halo;

