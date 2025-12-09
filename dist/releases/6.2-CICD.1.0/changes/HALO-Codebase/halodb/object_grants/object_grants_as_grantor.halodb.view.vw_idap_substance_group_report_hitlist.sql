-- liquibase formatted sql
-- changeset HALODB:1764246586869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idap_substance_group_report_hitlist.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idap_substance_group_report_hitlist.sql:null:4a86c149650062795c65d4196d9849a2c8c9970f:create

grant delete on halodb.vw_idap_substance_group_report_hitlist to halo;

grant insert on halodb.vw_idap_substance_group_report_hitlist to halo;

grant select on halodb.vw_idap_substance_group_report_hitlist to halo with grant option;

grant select on halodb.vw_idap_substance_group_report_hitlist to interface_datamart with grant option;

grant update on halodb.vw_idap_substance_group_report_hitlist to halo;

