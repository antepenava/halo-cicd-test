-- liquibase formatted sql
-- changeset HALODB:1764246599336 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mv_gom_page34_eu_licences.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mv_gom_page34_eu_licences.sql:null:8e80e32b1e7846d3b69166fa7f109ec2916f2233:create

grant delete on halodb.vw_mv_gom_page34_eu_licences to halo;

grant insert on halodb.vw_mv_gom_page34_eu_licences to halo;

grant select on halodb.vw_mv_gom_page34_eu_licences to halo with grant option;

grant select on halodb.vw_mv_gom_page34_eu_licences to interface_datamart with grant option;

grant update on halodb.vw_mv_gom_page34_eu_licences to halo;

