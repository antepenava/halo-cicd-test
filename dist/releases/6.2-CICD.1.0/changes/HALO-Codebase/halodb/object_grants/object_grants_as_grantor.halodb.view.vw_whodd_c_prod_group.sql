-- liquibase formatted sql
-- changeset HALODB:1764246602468 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_prod_group.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_prod_group.sql:null:f34e056f3bfa288aaf0e08e0f915d897c070b072:create

grant delete on halodb.vw_whodd_c_prod_group to halo;

grant insert on halodb.vw_whodd_c_prod_group to halo;

grant select on halodb.vw_whodd_c_prod_group to halo with grant option;

grant select on halodb.vw_whodd_c_prod_group to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_prod_group to halo;

