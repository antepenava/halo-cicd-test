-- liquibase formatted sql
-- changeset HALODB:1764246590117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_org_performance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_org_performance.sql:null:b9c0b6e79649b941a912d990c6cbd25bf4fc7666:create

grant delete on halodb.vw_mart_org_performance to halo;

grant insert on halodb.vw_mart_org_performance to halo;

grant select on halodb.vw_mart_org_performance to halo with grant option;

grant select on halodb.vw_mart_org_performance to interface_datamart with grant option;

grant update on halodb.vw_mart_org_performance to halo;

