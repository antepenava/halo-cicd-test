-- liquibase formatted sql
-- changeset HALODB:1764246602276 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_organization.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_organization.sql:null:8c76c3a5bd45b245cc87bf81ea56d1ea2b46ba99:create

grant delete on halodb.vw_whodd_c_organization to halo;

grant insert on halodb.vw_whodd_c_organization to halo;

grant select on halodb.vw_whodd_c_organization to halo with grant option;

grant select on halodb.vw_whodd_c_organization to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_organization to halo;

