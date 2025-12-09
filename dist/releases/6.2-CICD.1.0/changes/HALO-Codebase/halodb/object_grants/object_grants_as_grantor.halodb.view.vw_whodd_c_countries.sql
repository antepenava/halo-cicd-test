-- liquibase formatted sql
-- changeset HALODB:1764246601856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_countries.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_countries.sql:null:4821601e47196f9aa32f5a69d3b1619eff7d1388:create

grant delete on halodb.vw_whodd_c_countries to halo;

grant insert on halodb.vw_whodd_c_countries to halo;

grant select on halodb.vw_whodd_c_countries to halo with grant option;

grant select on halodb.vw_whodd_c_countries to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_countries to halo;

