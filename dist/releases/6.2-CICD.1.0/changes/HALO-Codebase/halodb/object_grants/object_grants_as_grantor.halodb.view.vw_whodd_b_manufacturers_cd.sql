-- liquibase formatted sql
-- changeset HALODB:1764246601663 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_manufacturers_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_manufacturers_cd.sql:null:8d1756e4f40849f2b55a7e8c671689ba2cec8824:create

grant delete on halodb.vw_whodd_b_manufacturers_cd to halo;

grant insert on halodb.vw_whodd_b_manufacturers_cd to halo;

grant select on halodb.vw_whodd_b_manufacturers_cd to halo;

grant select on halodb.vw_whodd_b_manufacturers_cd to interface_datamart;

grant update on halodb.vw_whodd_b_manufacturers_cd to halo;

