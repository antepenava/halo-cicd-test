-- liquibase formatted sql
-- changeset HALODB:1764246590511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hierarchy_delete_log.sql:null:2fb2bfd6918af240cc7ec097c5c479ef070e3046:create

grant delete on halodb.vw_meddra_hierarchy_delete_log to halo;

grant insert on halodb.vw_meddra_hierarchy_delete_log to halo;

grant select on halodb.vw_meddra_hierarchy_delete_log to halo with grant option;

grant select on halodb.vw_meddra_hierarchy_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_hierarchy_delete_log to halo;

