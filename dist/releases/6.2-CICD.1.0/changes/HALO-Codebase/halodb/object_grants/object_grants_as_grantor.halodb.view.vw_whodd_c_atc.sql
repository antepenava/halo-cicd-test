-- liquibase formatted sql
-- changeset HALODB:1764246601790 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_atc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_atc.sql:null:1770335fadd19e6ebef316f7a4bf9d9971ee0acf:create

grant delete on halodb.vw_whodd_c_atc to halo;

grant insert on halodb.vw_whodd_c_atc to halo;

grant select on halodb.vw_whodd_c_atc to halo;

grant select on halodb.vw_whodd_c_atc to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_atc to halo;

