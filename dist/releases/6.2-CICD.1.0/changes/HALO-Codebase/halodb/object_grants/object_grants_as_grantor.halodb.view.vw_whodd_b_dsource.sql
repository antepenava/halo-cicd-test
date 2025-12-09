-- liquibase formatted sql
-- changeset HALODB:1764246601307 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_dsource.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_dsource.sql:null:e125495d44b13c93085f296b5d99e364e27b1e30:create

grant delete on halodb.vw_whodd_b_dsource to halo;

grant insert on halodb.vw_whodd_b_dsource to halo;

grant select on halodb.vw_whodd_b_dsource to halo with grant option;

grant select on halodb.vw_whodd_b_dsource to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_dsource to halo;

