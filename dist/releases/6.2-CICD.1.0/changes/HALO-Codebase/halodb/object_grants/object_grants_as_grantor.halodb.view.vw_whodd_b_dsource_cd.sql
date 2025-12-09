-- liquibase formatted sql
-- changeset HALODB:1764246601340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_dsource_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_dsource_cd.sql:null:6defe87c5947fccbb3af7ec6243a111f9939d41d:create

grant delete on halodb.vw_whodd_b_dsource_cd to halo;

grant insert on halodb.vw_whodd_b_dsource_cd to halo;

grant select on halodb.vw_whodd_b_dsource_cd to halo;

grant select on halodb.vw_whodd_b_dsource_cd to interface_datamart;

grant update on halodb.vw_whodd_b_dsource_cd to halo;

